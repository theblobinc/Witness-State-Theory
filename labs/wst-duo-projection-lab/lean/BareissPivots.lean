/-
Step 167 — fraction-free (Bareiss) pivot extraction over Int.
Core Lean 4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
Motivation (steps 165-166, prod4 receipts): the Rat-based Gaussian
elimination does not kernel-reduce — step 166's per-layer bisect found
normalizeRow (Rat division) is the FIRST layer where `rfl` fails, and
every downstream layer inherits the failure, while #eval/#reduce
succeed everywhere. Int equality and arithmetic kernel-reduce cleanly,
so pivot detection moves to Int. Rational matrices enter by clearing
denominators per row (nonzero row scaling preserves RREF pivots) —
an engine-side step; this file's object is the integer matrix.
Bareiss-pivots = RREF-pivots is a THEOREM TO PROVE, not assumed; the
computational agreement (permanent regressions + 500/500 seeded
random, step 167) is evidence within bounds.
-/

namespace DuoProj

/-- Structural column access over Int rows (replaces List.getD). -/
def getAtI : Nat → List Int → Int
  | _, [] => 0
  | 0, x :: _ => x
  | n + 1, _ :: xs => getAtI n xs

/-- Offset of the first row whose column-`c` entry is nonzero. -/
def findPivotFrom : Nat → List (List Int) → Option Nat
  | _, [] => none
  | c, row :: rows =>
    if getAtI c row = 0 then (findPivotFrom c rows).map (· + 1)
    else some 0

/-- Row at index `n` (empty row out of range). -/
def rowAtI : Nat → List (List Int) → List Int
  | _, [] => []
  | 0, a :: _ => a
  | n + 1, _ :: rows => rowAtI n rows

/-- Replace the row at index `n` by `v`. -/
def setRowAtI : Nat → List Int → List (List Int) → List (List Int)
  | _, _, [] => []
  | 0, v, _ :: rows => v :: rows
  | n + 1, v, a :: rows => a :: setRowAtI n v rows

/-- Swap rows `i` and `j`. -/
def swapRowsI (i j : Nat) (rows : List (List Int)) : List (List Int) :=
  setRowAtI i (rowAtI j rows) (setRowAtI j (rowAtI i rows) rows)

/-- Indexed map over rows. -/
def mapIdxI : (Nat → List Int → List Int) → Nat → List (List Int) → List (List Int)
  | _, _, [] => []
  | f, n, r :: rs => f n r :: mapIdxI f (n + 1) rs

/-- One Bareiss elimination pass below pivot row `r`: for rows j > r,
row_j := (piv * row_j - row_j[c] * prow) / prev (exact division). -/
def elimBelowI (c r : Nat) (piv prev : Int) (prow : List Int)
    (rows : List (List Int)) : List (List Int) :=
  mapIdxI (fun j row =>
    if j > r then
      row.zipWith (fun a b => (piv * a - getAtI c row * b) / prev) prow
    else row) 0 rows

/-- Bareiss pivot extraction. Fuel bounds the column scan; `r` is the
pivot-row count so far; `prev` is the previous pivot (1 initially). -/
def bareiss : Nat → Nat → Nat → Int → List (List Int) → List Nat
  | 0, _, _, _, _ => []
  | fuel + 1, c, r, prev, rows =>
    match findPivotFrom c (rows.drop r) with
    | none => bareiss fuel (c + 1) r prev rows
    | some off =>
      let rows1 := swapRowsI r (r + off) rows
      let piv := getAtI c (rowAtI r rows1)
      let rows2 := elimBelowI c r piv prev (rowAtI r rows1) rows1
      c :: bareiss fuel (c + 1) (r + 1) piv rows2

/-- Pivot columns of an integer matrix (fuel = first row length). -/
def bareissPivots (rows : List (List Int)) : List Nat :=
  match rows with
  | [] => []
  | r0 :: _ => bareiss r0.length 0 0 1 rows

/-- Reviewer counterexample A: [[1,0],[1,0]] -> [0]. -/
theorem bareiss_counterexampleA : bareissPivots [[1, 0], [1, 0]] = [0] := by
  decide

/-- Reviewer counterexample B: [[0,1],[1,0]] -> [0, 1]. -/
theorem bareiss_counterexampleB : bareissPivots [[0, 1], [1, 0]] = [0, 1] := by
  decide

/-- Rev 158 regression: [[1,1],[1,0]] -> [0, 1] (echelon extraction
gave [0]; true RREF pivots are [0, 1]). -/
theorem bareiss_regression_110 : bareissPivots [[1, 1], [1, 0]] = [0, 1] := by
  decide

/-- Empty matrix: no pivots. -/
theorem bareiss_empty : bareissPivots [] = [] := by decide

/-- Zero row: no pivots. -/
theorem bareiss_zero_row : bareissPivots [[0, 0, 0]] = [] := by decide

/-- Single row [[0,1]]: pivot [1] — the case even Rat `rfl` could not
close in step 165. -/
theorem bareiss_single : bareissPivots [[0, 1]] = [1] := by decide

/-
Step 171 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the six step-167 regressions, before `/-
Step 176 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, before `/-
Step 177 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-176 segment, before `/-
Step 178 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-177 segment, before `/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–177). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the RECURSION
LIFT for the zero-pattern argument, at row and pass level. Step 177
proved the scalar entry lemma (exact division by a nonzero divisor
preserves zeroness of a numerator). This segment proves the two
generic list lifts that carry a pointwise zero-equivalence through
one elimination pass:

  (1) `zipWith_zeroPattern_eq`: if two entry functions agree on
      zeroness for every pair, the rows they produce by `zipWith`
      have the same zero pattern.
  (2) `mapIdxI_zeroPattern_eq`: if two row functions agree on zero
      patterns row by row, the indexed passes they define have the
      same list of row zero patterns.
  (3) `elimBelow_zeroPattern_eq`: the corollary for the lab's actual
      passes — under the pointwise hypothesis that every Bareiss
      numerator vanishes iff its quotient by `prev` does (exactly
      what step 177 + the divisibility invariant supply entrywise),
      one `elimBelowI` pass and one `elimBelowQ` pass produce the
      same row zero patterns. NOTE the hypothesis is per-row: the
      factor is `getAtI c row`, the row's own entry, and the Q pass
      must use its OWN pivot value (the analogue's rows are scaled;
      using the other recursion's pivot breaks the zero pattern —
      computational counterexample recorded in step178-notes.md).

What is NOT proved here: the fuel recursion itself — that the
pointwise hypothesis of (3) is maintained at every step of
`bareiss`/`qbareiss` (that is the divisibility invariant, plus the
scaling relation between the two recursions' rows), and hence
`bareissPivots = qbareissPivots` universally. Those are the remaining
named items of rung 1′. Computational evidence (local, seed 178):
pass-level zero-pattern agreement 8000/8000 systems, 15,520
elimination passes, 54,141 rows.
First compile checks: the `zeroPattern` unfolding in the `zipWith`
induction (fallback: `simp only [zeroPattern, List.map_cons]` with
explicit equation lemmas), and the `if_pos`/`if_neg` split in (3)
(fallback: `split` + the two generic lemmas applied in each branch).
-/

/-- Zero pattern of an integer row: `true` exactly at zero entries. -/
def zeroPattern (row : List Int) : List Bool :=
  row.map (fun x => if x = 0 then true else false)

/-- Row-level lift: pointwise zeroness agreement of the entry
functions implies equal zero patterns of the zipped rows. -/
theorem zipWith_zeroPattern_eq {g h : Int → Int → Int} :
    ∀ (row prow : List Int), (∀ a b, g a b = 0 ↔ h a b = 0) →
      zeroPattern (row.zipWith g prow) = zeroPattern (row.zipWith h prow)
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: as, b :: bs, H => by
    have ih := zipWith_zeroPattern_eq as bs H
    have hab : (if g a b = 0 then true else false)
        = (if h a b = 0 then true else false) := by
      by_cases hz : g a b = 0
      · rw [if_pos hz, if_pos ((H a b).mp hz)]
      · rw [if_neg hz, if_neg (fun hh => hz ((H a b).mpr hh))]
    show (if g a b = 0 then true else false) :: zeroPattern (as.zipWith g bs)
        = (if h a b = 0 then true else false) :: zeroPattern (as.zipWith h bs)
    rw [hab, ih]

/-- Pass-level lift: row functions agreeing on zero patterns give
passes with equal lists of row zero patterns, at any start index. -/
theorem mapIdxI_zeroPattern_eq {f g : Nat → List Int → List Int}
    (H : ∀ j row, zeroPattern (f j row) = zeroPattern (g j row)) :
    ∀ (n : Nat) (rows : List (List Int)),
      (mapIdxI f n rows).map zeroPattern
        = (mapIdxI g n rows).map zeroPattern
  | _, [] => rfl
  | n, row :: rows => by
    have ih := mapIdxI_zeroPattern_eq H (n + 1) rows
    simp only [mapIdxI, List.map_cons, H n row, ih]

/-- One-pass corollary for the lab's two elimination passes: if every
Bareiss numerator for every row vanishes iff its exact quotient by
`prev` does, then one `elimBelowI` pass and one `elimBelowQ` pass
(with the same pivot value — each recursion's own, on its own rows)
yield the same row zero patterns. -/
theorem elimBelow_zeroPattern_eq {c r : Nat} {piv prev : Int}
    {prow : List Int}
    (H : ∀ (row : List Int) (a b : Int),
      (piv * a - getAtI c row * b) / prev = 0
        ↔ piv * a - getAtI c row * b = 0)
    (rows : List (List Int)) :
    (elimBelowI c r piv prev prow rows).map zeroPattern
      = (elimBelowQ c r piv prow rows).map zeroPattern := by
  apply mapIdxI_zeroPattern_eq
  intro j row
  by_cases hj : j > r
  · simp only [elimBelowI, elimBelowQ, hj, if_true]
    exact zipWith_zeroPattern_eq row prow (H row)
  · simp only [elimBelowI, elimBelowQ, hj, if_false]

/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–176). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the scalar heart
of the zero-pattern induction. Bareiss exact division: when prev ≠ 0
and prev divides the numerator x, the quotient x / prev vanishes iff
the numerator does. Entry-level form: for the Bareiss update
numerator piv*a - f*b, under prev ∣ piv*a - f*b and prev ≠ 0,
(piv*a - f*b) / prev = 0 ↔ piv*a - f*b = 0 — i.e. one elimination
step of `elimBelowI` and of the division-free `elimBelowQ` produce
entries with the SAME zero pattern, provided the divisibility
invariant holds. The invariant itself (prev divides every numerator
at every step — the Sylvester/Bareiss divisibility fact) is NOT
proved here; computationally it held in 8000/8000 random systems,
87,470/87,470 numerator entries (local, seed 177), with full
zero-pattern agreement after every step. Lifting the entry lemma
through the recursion, and proving the divisibility invariant, are
the remaining rungs — NOT claimed.
First compile check: `Int.mul_ediv_cancel_left` name/signature in
core Lean 4.35.0; fallback `Int.ediv_mul_cancel` / omega-assisted
forms if it differs.
-/

/-- Scalar zero-pattern lemma for exact division. -/
theorem div_zero_iff_of_dvd {prev x : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ x) : x / prev = 0 ↔ x = 0 := by
  obtain ⟨k, hk⟩ := hdvd
  have hdiv : x / prev = k := by
    rw [hk]
    exact Int.mul_ediv_cancel_left k hprev
  constructor
  · intro h
    rw [hdiv] at h
    rw [hk, h]
    omega
  · intro h
    rw [h]
    exact Int.zero_ediv prev

/-- Entry-level form for one Bareiss update numerator. -/
theorem bareiss_entry_zero_iff {prev piv a f b : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ piv * a - f * b) :
    (piv * a - f * b) / prev = 0 ↔ piv * a - f * b = 0 :=
  div_zero_iff_of_dvd hprev hdvd

/-- The pivot entry itself is untouched by the prev-division question:
a nonzero numerator with exact division stays nonzero after division
(contrapositive form, the direction pivot search consumes). -/
theorem bareiss_entry_ne_of_ne {prev piv a f b : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ piv * a - f * b) (hne : piv * a - f * b ≠ 0) :
    (piv * a - f * b) / prev ≠ 0 :=
  fun h => hne ((bareiss_entry_zero_iff hprev hdvd).mp h)

/-
Step 178 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-177 segment, before `/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–177). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the RECURSION
LIFT for the zero-pattern argument, at row and pass level. Step 177
proved the scalar entry lemma (exact division by a nonzero divisor
preserves zeroness of a numerator). This segment proves the two
generic list lifts that carry a pointwise zero-equivalence through
one elimination pass:

  (1) `zipWith_zeroPattern_eq`: if two entry functions agree on
      zeroness for every pair, the rows they produce by `zipWith`
      have the same zero pattern.
  (2) `mapIdxI_zeroPattern_eq`: if two row functions agree on zero
      patterns row by row, the indexed passes they define have the
      same list of row zero patterns.
  (3) `elimBelow_zeroPattern_eq`: the corollary for the lab's actual
      passes — under the pointwise hypothesis that every Bareiss
      numerator vanishes iff its quotient by `prev` does (exactly
      what step 177 + the divisibility invariant supply entrywise),
      one `elimBelowI` pass and one `elimBelowQ` pass produce the
      same row zero patterns. NOTE the hypothesis is per-row: the
      factor is `getAtI c row`, the row's own entry, and the Q pass
      must use its OWN pivot value (the analogue's rows are scaled;
      using the other recursion's pivot breaks the zero pattern —
      computational counterexample recorded in step178-notes.md).

What is NOT proved here: the fuel recursion itself — that the
pointwise hypothesis of (3) is maintained at every step of
`bareiss`/`qbareiss` (that is the divisibility invariant, plus the
scaling relation between the two recursions' rows), and hence
`bareissPivots = qbareissPivots` universally. Those are the remaining
named items of rung 1′. Computational evidence (local, seed 178):
pass-level zero-pattern agreement 8000/8000 systems, 15,520
elimination passes, 54,141 rows.
First compile checks: the `zeroPattern` unfolding in the `zipWith`
induction (fallback: `simp only [zeroPattern, List.map_cons]` with
explicit equation lemmas), and the `if_pos`/`if_neg` split in (3)
(fallback: `split` + the two generic lemmas applied in each branch).
-/

/-- Zero pattern of an integer row: `true` exactly at zero entries. -/
def zeroPattern (row : List Int) : List Bool :=
  row.map (fun x => if x = 0 then true else false)

/-- Row-level lift: pointwise zeroness agreement of the entry
functions implies equal zero patterns of the zipped rows. -/
theorem zipWith_zeroPattern_eq {g h : Int → Int → Int} :
    ∀ (row prow : List Int), (∀ a b, g a b = 0 ↔ h a b = 0) →
      zeroPattern (row.zipWith g prow) = zeroPattern (row.zipWith h prow)
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: as, b :: bs, H => by
    have ih := zipWith_zeroPattern_eq as bs H
    have hab : (if g a b = 0 then true else false)
        = (if h a b = 0 then true else false) := by
      by_cases hz : g a b = 0
      · rw [if_pos hz, if_pos ((H a b).mp hz)]
      · rw [if_neg hz, if_neg (fun hh => hz ((H a b).mpr hh))]
    show (if g a b = 0 then true else false) :: zeroPattern (as.zipWith g bs)
        = (if h a b = 0 then true else false) :: zeroPattern (as.zipWith h bs)
    rw [hab, ih]

/-- Pass-level lift: row functions agreeing on zero patterns give
passes with equal lists of row zero patterns, at any start index. -/
theorem mapIdxI_zeroPattern_eq {f g : Nat → List Int → List Int}
    (H : ∀ j row, zeroPattern (f j row) = zeroPattern (g j row)) :
    ∀ (n : Nat) (rows : List (List Int)),
      (mapIdxI f n rows).map zeroPattern
        = (mapIdxI g n rows).map zeroPattern
  | _, [] => rfl
  | n, row :: rows => by
    have ih := mapIdxI_zeroPattern_eq H (n + 1) rows
    simp only [mapIdxI, List.map_cons, H n row, ih]

/-- One-pass corollary for the lab's two elimination passes: if every
Bareiss numerator for every row vanishes iff its exact quotient by
`prev` does, then one `elimBelowI` pass and one `elimBelowQ` pass
(with the same pivot value — each recursion's own, on its own rows)
yield the same row zero patterns. -/
theorem elimBelow_zeroPattern_eq {c r : Nat} {piv prev : Int}
    {prow : List Int}
    (H : ∀ (row : List Int) (a b : Int),
      (piv * a - getAtI c row * b) / prev = 0
        ↔ piv * a - getAtI c row * b = 0)
    (rows : List (List Int)) :
    (elimBelowI c r piv prev prow rows).map zeroPattern
      = (elimBelowQ c r piv prow rows).map zeroPattern := by
  apply mapIdxI_zeroPattern_eq
  intro j row
  by_cases hj : j > r
  · simp only [elimBelowI, elimBelowQ, hj, if_true]
    exact zipWith_zeroPattern_eq row prow (H row)
  · simp only [elimBelowI, elimBelowQ, hj, if_false]

/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean 4.35.0 only; no Mathlib, no
sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (no local Lean
toolchain; prod4 deployment flagged for main-chat execution, in the
queue after steps 171–175). The install script restores the file on
compile failure, following the established step pattern.

Purpose (adopted directive A.3, rank-half rung 1′): the division-free
analogue of Bareiss elimination. `elimBelowQ` drops the exact division
by `prev` (update `piv * a - f * b`, no `/ prev`); `qbareiss` mirrors
`bareiss` step for step otherwise. Rung 1′ strategy: pivots are a
zero-pattern property — for exact Bareiss division with prev ≠ 0,
(piv*a - f*b) / prev = 0 iff piv*a - f*b = 0 — so the two recursions
should produce identical pivot lists, and the Q-analogue's row span
over Q is preserved by construction (each updated row is a Q-linear
combination with pivot coefficient piv ≠ 0 on the pivot row), letting
the rank half avoid the Sylvester divisibility sub-lemma.

What this segment proves NOW: nothing universal. It defines the
analogue and kernel-checks (`decide`) the pivot-list equality
qbareissPivots = bareissPivots on the permanent regressions plus two
multi-step matrices that exercise genuine Bareiss division
([[2,3],[4,5]] with prev = 2 at step 2; [[2,4,6],[1,1,1],[3,0,2]]).
The universal zero-pattern induction is the NEXT rung and is NOT
claimed here. Computational evidence (local, seed 176): integer
Bareiss == division-free analogue on 8000/8000 random matrices and
500/500 observability stacks.
-/

/-- One division-free elimination pass below pivot row `r`:
row_j := piv * row_j - row_j[c] * prow (no division by prev). -/
def elimBelowQ (c r : Nat) (piv : Int) (prow : List Int)
    (rows : List (List Int)) : List (List Int) :=
  mapIdxI (fun j row =>
    if j > r then
      row.zipWith (fun a b => piv * a - getAtI c row * b) prow
    else row) 0 rows

/-- Division-free Bareiss pivot extraction: mirrors `bareiss` with
`elimBelowQ`; no `prev` is tracked because no division occurs. -/
def qbareiss : Nat → Nat → Nat → List (List Int) → List Nat
  | 0, _, _, _ => []
  | fuel + 1, c, r, rows =>
    match findPivotFrom c (rows.drop r) with
    | none => qbareiss fuel (c + 1) r rows
    | some off =>
      let rows1 := swapRowsI r (r + off) rows
      let piv := getAtI c (rowAtI r rows1)
      let rows2 := elimBelowQ c r piv (rowAtI r rows1) rows1
      c :: qbareiss fuel (c + 1) (r + 1) rows2

/-- Pivot columns under the division-free analogue. -/
def qbareissPivots (rows : List (List Int)) : List Nat :=
  match rows with
  | [] => []
  | r0 :: _ => qbareiss r0.length 0 0 rows

/-- Rung 1′ finite kernel checks: the division-free analogue yields
exactly the integer Bareiss pivot list on the permanent regressions. -/
theorem qbareiss_eq_A : qbareissPivots [[1, 0], [1, 0]]
    = bareissPivots [[1, 0], [1, 0]] := by decide

theorem qbareiss_eq_B : qbareissPivots [[0, 1], [1, 0]]
    = bareissPivots [[0, 1], [1, 0]] := by decide

theorem qbareiss_eq_110 : qbareissPivots [[1, 1], [1, 0]]
    = bareissPivots [[1, 1], [1, 0]] := by decide

theorem qbareiss_eq_empty : qbareissPivots ([] : List (List Int))
    = bareissPivots [] := by decide

theorem qbareiss_eq_zero_row : qbareissPivots [[0, 0, 0]]
    = bareissPivots [[0, 0, 0]] := by decide

theorem qbareiss_eq_single : qbareissPivots [[0, 1]]
    = bareissPivots [[0, 1]] := by decide

/-- Multi-step check exercising genuine division (prev = 2):
both recursions give [0, 1]. -/
theorem qbareiss_eq_2345 : qbareissPivots [[2, 3], [4, 5]]
    = bareissPivots [[2, 3], [4, 5]] := by decide

/-- Three-pivot multi-step check: both recursions give [0, 1, 2]. -/
theorem qbareiss_eq_3x3 : qbareissPivots [[2, 4, 6], [1, 1, 1], [3, 0, 2]]
    = bareissPivots [[2, 4, 6], [1, 1, 1], [3, 0, 2]] := by decide

/-- The analogue's own pivot values on the two counterexamples. -/
theorem qbareiss_counterexampleA : qbareissPivots [[1, 0], [1, 0]] = [0] := by
  decide

theorem qbareiss_counterexampleB : qbareissPivots [[0, 1], [1, 0]] = [0, 1] := by
  decide

/-
Step 177 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-176 segment, before `/-
Step 178 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-177 segment, before `/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–177). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the RECURSION
LIFT for the zero-pattern argument, at row and pass level. Step 177
proved the scalar entry lemma (exact division by a nonzero divisor
preserves zeroness of a numerator). This segment proves the two
generic list lifts that carry a pointwise zero-equivalence through
one elimination pass:

  (1) `zipWith_zeroPattern_eq`: if two entry functions agree on
      zeroness for every pair, the rows they produce by `zipWith`
      have the same zero pattern.
  (2) `mapIdxI_zeroPattern_eq`: if two row functions agree on zero
      patterns row by row, the indexed passes they define have the
      same list of row zero patterns.
  (3) `elimBelow_zeroPattern_eq`: the corollary for the lab's actual
      passes — under the pointwise hypothesis that every Bareiss
      numerator vanishes iff its quotient by `prev` does (exactly
      what step 177 + the divisibility invariant supply entrywise),
      one `elimBelowI` pass and one `elimBelowQ` pass produce the
      same row zero patterns. NOTE the hypothesis is per-row: the
      factor is `getAtI c row`, the row's own entry, and the Q pass
      must use its OWN pivot value (the analogue's rows are scaled;
      using the other recursion's pivot breaks the zero pattern —
      computational counterexample recorded in step178-notes.md).

What is NOT proved here: the fuel recursion itself — that the
pointwise hypothesis of (3) is maintained at every step of
`bareiss`/`qbareiss` (that is the divisibility invariant, plus the
scaling relation between the two recursions' rows), and hence
`bareissPivots = qbareissPivots` universally. Those are the remaining
named items of rung 1′. Computational evidence (local, seed 178):
pass-level zero-pattern agreement 8000/8000 systems, 15,520
elimination passes, 54,141 rows.
First compile checks: the `zeroPattern` unfolding in the `zipWith`
induction (fallback: `simp only [zeroPattern, List.map_cons]` with
explicit equation lemmas), and the `if_pos`/`if_neg` split in (3)
(fallback: `split` + the two generic lemmas applied in each branch).
-/

/-- Zero pattern of an integer row: `true` exactly at zero entries. -/
def zeroPattern (row : List Int) : List Bool :=
  row.map (fun x => if x = 0 then true else false)

/-- Row-level lift: pointwise zeroness agreement of the entry
functions implies equal zero patterns of the zipped rows. -/
theorem zipWith_zeroPattern_eq {g h : Int → Int → Int} :
    ∀ (row prow : List Int), (∀ a b, g a b = 0 ↔ h a b = 0) →
      zeroPattern (row.zipWith g prow) = zeroPattern (row.zipWith h prow)
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: as, b :: bs, H => by
    have ih := zipWith_zeroPattern_eq as bs H
    have hab : (if g a b = 0 then true else false)
        = (if h a b = 0 then true else false) := by
      by_cases hz : g a b = 0
      · rw [if_pos hz, if_pos ((H a b).mp hz)]
      · rw [if_neg hz, if_neg (fun hh => hz ((H a b).mpr hh))]
    show (if g a b = 0 then true else false) :: zeroPattern (as.zipWith g bs)
        = (if h a b = 0 then true else false) :: zeroPattern (as.zipWith h bs)
    rw [hab, ih]

/-- Pass-level lift: row functions agreeing on zero patterns give
passes with equal lists of row zero patterns, at any start index. -/
theorem mapIdxI_zeroPattern_eq {f g : Nat → List Int → List Int}
    (H : ∀ j row, zeroPattern (f j row) = zeroPattern (g j row)) :
    ∀ (n : Nat) (rows : List (List Int)),
      (mapIdxI f n rows).map zeroPattern
        = (mapIdxI g n rows).map zeroPattern
  | _, [] => rfl
  | n, row :: rows => by
    have ih := mapIdxI_zeroPattern_eq H (n + 1) rows
    simp only [mapIdxI, List.map_cons, H n row, ih]

/-- One-pass corollary for the lab's two elimination passes: if every
Bareiss numerator for every row vanishes iff its exact quotient by
`prev` does, then one `elimBelowI` pass and one `elimBelowQ` pass
(with the same pivot value — each recursion's own, on its own rows)
yield the same row zero patterns. -/
theorem elimBelow_zeroPattern_eq {c r : Nat} {piv prev : Int}
    {prow : List Int}
    (H : ∀ (row : List Int) (a b : Int),
      (piv * a - getAtI c row * b) / prev = 0
        ↔ piv * a - getAtI c row * b = 0)
    (rows : List (List Int)) :
    (elimBelowI c r piv prev prow rows).map zeroPattern
      = (elimBelowQ c r piv prow rows).map zeroPattern := by
  apply mapIdxI_zeroPattern_eq
  intro j row
  by_cases hj : j > r
  · simp only [elimBelowI, elimBelowQ, hj, if_true]
    exact zipWith_zeroPattern_eq row prow (H row)
  · simp only [elimBelowI, elimBelowQ, hj, if_false]

/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–176). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the scalar heart
of the zero-pattern induction. Bareiss exact division: when prev ≠ 0
and prev divides the numerator x, the quotient x / prev vanishes iff
the numerator does. Entry-level form: for the Bareiss update
numerator piv*a - f*b, under prev ∣ piv*a - f*b and prev ≠ 0,
(piv*a - f*b) / prev = 0 ↔ piv*a - f*b = 0 — i.e. one elimination
step of `elimBelowI` and of the division-free `elimBelowQ` produce
entries with the SAME zero pattern, provided the divisibility
invariant holds. The invariant itself (prev divides every numerator
at every step — the Sylvester/Bareiss divisibility fact) is NOT
proved here; computationally it held in 8000/8000 random systems,
87,470/87,470 numerator entries (local, seed 177), with full
zero-pattern agreement after every step. Lifting the entry lemma
through the recursion, and proving the divisibility invariant, are
the remaining rungs — NOT claimed.
First compile check: `Int.mul_ediv_cancel_left` name/signature in
core Lean 4.35.0; fallback `Int.ediv_mul_cancel` / omega-assisted
forms if it differs.
-/

/-- Scalar zero-pattern lemma for exact division. -/
theorem div_zero_iff_of_dvd {prev x : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ x) : x / prev = 0 ↔ x = 0 := by
  obtain ⟨k, hk⟩ := hdvd
  have hdiv : x / prev = k := by
    rw [hk]
    exact Int.mul_ediv_cancel_left k hprev
  constructor
  · intro h
    rw [hdiv] at h
    rw [hk, h]
    omega
  · intro h
    rw [h]
    exact Int.zero_ediv prev

/-- Entry-level form for one Bareiss update numerator. -/
theorem bareiss_entry_zero_iff {prev piv a f b : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ piv * a - f * b) :
    (piv * a - f * b) / prev = 0 ↔ piv * a - f * b = 0 :=
  div_zero_iff_of_dvd hprev hdvd

/-- The pivot entry itself is untouched by the prev-division question:
a nonzero numerator with exact division stays nonzero after division
(contrapositive form, the direction pivot search consumes). -/
theorem bareiss_entry_ne_of_ne {prev piv a f b : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ piv * a - f * b) (hne : piv * a - f * b ≠ 0) :
    (piv * a - f * b) / prev ≠ 0 :=
  fun h => hne ((bareiss_entry_zero_iff hprev hdvd).mp h)

/-
Step 178 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-177 segment, before `/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–177). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the RECURSION
LIFT for the zero-pattern argument, at row and pass level. Step 177
proved the scalar entry lemma (exact division by a nonzero divisor
preserves zeroness of a numerator). This segment proves the two
generic list lifts that carry a pointwise zero-equivalence through
one elimination pass:

  (1) `zipWith_zeroPattern_eq`: if two entry functions agree on
      zeroness for every pair, the rows they produce by `zipWith`
      have the same zero pattern.
  (2) `mapIdxI_zeroPattern_eq`: if two row functions agree on zero
      patterns row by row, the indexed passes they define have the
      same list of row zero patterns.
  (3) `elimBelow_zeroPattern_eq`: the corollary for the lab's actual
      passes — under the pointwise hypothesis that every Bareiss
      numerator vanishes iff its quotient by `prev` does (exactly
      what step 177 + the divisibility invariant supply entrywise),
      one `elimBelowI` pass and one `elimBelowQ` pass produce the
      same row zero patterns. NOTE the hypothesis is per-row: the
      factor is `getAtI c row`, the row's own entry, and the Q pass
      must use its OWN pivot value (the analogue's rows are scaled;
      using the other recursion's pivot breaks the zero pattern —
      computational counterexample recorded in step178-notes.md).

What is NOT proved here: the fuel recursion itself — that the
pointwise hypothesis of (3) is maintained at every step of
`bareiss`/`qbareiss` (that is the divisibility invariant, plus the
scaling relation between the two recursions' rows), and hence
`bareissPivots = qbareissPivots` universally. Those are the remaining
named items of rung 1′. Computational evidence (local, seed 178):
pass-level zero-pattern agreement 8000/8000 systems, 15,520
elimination passes, 54,141 rows.
First compile checks: the `zeroPattern` unfolding in the `zipWith`
induction (fallback: `simp only [zeroPattern, List.map_cons]` with
explicit equation lemmas), and the `if_pos`/`if_neg` split in (3)
(fallback: `split` + the two generic lemmas applied in each branch).
-/

/-- Zero pattern of an integer row: `true` exactly at zero entries. -/
def zeroPattern (row : List Int) : List Bool :=
  row.map (fun x => if x = 0 then true else false)

/-- Row-level lift: pointwise zeroness agreement of the entry
functions implies equal zero patterns of the zipped rows. -/
theorem zipWith_zeroPattern_eq {g h : Int → Int → Int} :
    ∀ (row prow : List Int), (∀ a b, g a b = 0 ↔ h a b = 0) →
      zeroPattern (row.zipWith g prow) = zeroPattern (row.zipWith h prow)
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: as, b :: bs, H => by
    have ih := zipWith_zeroPattern_eq as bs H
    have hab : (if g a b = 0 then true else false)
        = (if h a b = 0 then true else false) := by
      by_cases hz : g a b = 0
      · rw [if_pos hz, if_pos ((H a b).mp hz)]
      · rw [if_neg hz, if_neg (fun hh => hz ((H a b).mpr hh))]
    show (if g a b = 0 then true else false) :: zeroPattern (as.zipWith g bs)
        = (if h a b = 0 then true else false) :: zeroPattern (as.zipWith h bs)
    rw [hab, ih]

/-- Pass-level lift: row functions agreeing on zero patterns give
passes with equal lists of row zero patterns, at any start index. -/
theorem mapIdxI_zeroPattern_eq {f g : Nat → List Int → List Int}
    (H : ∀ j row, zeroPattern (f j row) = zeroPattern (g j row)) :
    ∀ (n : Nat) (rows : List (List Int)),
      (mapIdxI f n rows).map zeroPattern
        = (mapIdxI g n rows).map zeroPattern
  | _, [] => rfl
  | n, row :: rows => by
    have ih := mapIdxI_zeroPattern_eq H (n + 1) rows
    simp only [mapIdxI, List.map_cons, H n row, ih]

/-- One-pass corollary for the lab's two elimination passes: if every
Bareiss numerator for every row vanishes iff its exact quotient by
`prev` does, then one `elimBelowI` pass and one `elimBelowQ` pass
(with the same pivot value — each recursion's own, on its own rows)
yield the same row zero patterns. -/
theorem elimBelow_zeroPattern_eq {c r : Nat} {piv prev : Int}
    {prow : List Int}
    (H : ∀ (row : List Int) (a b : Int),
      (piv * a - getAtI c row * b) / prev = 0
        ↔ piv * a - getAtI c row * b = 0)
    (rows : List (List Int)) :
    (elimBelowI c r piv prev prow rows).map zeroPattern
      = (elimBelowQ c r piv prow rows).map zeroPattern := by
  apply mapIdxI_zeroPattern_eq
  intro j row
  by_cases hj : j > r
  · simp only [elimBelowI, elimBelowQ, hj, if_true]
    exact zipWith_zeroPattern_eq row prow (H row)
  · simp only [elimBelowI, elimBelowQ, hj, if_false]

/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`).
Core Lean 4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (no local Lean
toolchain; prod4 deployment flagged for main-chat execution). The
install script restores the file on compile failure, following the
established step pattern.

Purpose (adopted directive A.3, bridge option (b)): the abstract stack
model's theorems consume pivot lists that are strictly increasing and
bounded by the column count. These lemmas prove exactly those two
interface properties for the ENGINE's pivot extraction (`bareiss`),
plus the length bound, by induction on fuel — without assuming
Bareiss = RREF. The remaining bridge content (the pivot list's length
equals the RREF rank / stackRank) is NOT claimed here.

Proof pattern: induction on fuel, generalizing c r prev rows; case
split on findPivotFrom; the recursive call in both branches starts at
column c+1, which is what makes the bounds go through.
-/

/-- Every pivot produced from starting column `c` is at least `c`. -/
theorem bareiss_ge : ∀ {fuel c r : Nat} {prev : Int} {rows : List (List Int)}
    {p : Nat}, p ∈ bareiss fuel c r prev rows → c ≤ p := by
  intro fuel
  induction fuel with
  | zero =>
      intro c r prev rows p hp
      simp [bareiss] at hp
  | succ fuel ih =>
      intro c r prev rows p hp
      cases h : findPivotFrom c (rows.drop r) with
      | none =>
          have hp' : p ∈ bareiss fuel (c + 1) r prev rows := by
            have e : bareiss (fuel + 1) c r prev rows
                = bareiss fuel (c + 1) r prev rows := by
              simp [bareiss, h]
            rw [e] at hp
            exact hp
          have := ih hp'
          omega
      | some off =>
          have e : bareiss (fuel + 1) c r prev rows
              = c :: bareiss fuel (c + 1) (r + 1)
                  (getAtI c (rowAtI r (swapRowsI r (r + off) rows)))
                  (elimBelowI c r
                    (getAtI c (rowAtI r (swapRowsI r (r + off) rows))) prev
                    (rowAtI r (swapRowsI r (r + off) rows))
                    (swapRowsI r (r + off) rows)) := by
            simp [bareiss, h]
          rw [e] at hp
          cases hp with
          | head => exact Nat.le_refl c
          | tail _ hp'' =>
              have := ih hp''
              omega

/-- Every pivot produced within `fuel` columns from `c` is `< c + fuel`. -/
theorem bareiss_lt : ∀ {fuel c r : Nat} {prev : Int} {rows : List (List Int)}
    {p : Nat}, p ∈ bareiss fuel c r prev rows → p < c + fuel := by
  intro fuel
  induction fuel with
  | zero =>
      intro c r prev rows p hp
      simp [bareiss] at hp
  | succ fuel ih =>
      intro c r prev rows p hp
      cases h : findPivotFrom c (rows.drop r) with
      | none =>
          have hp' : p ∈ bareiss fuel (c + 1) r prev rows := by
            have e : bareiss (fuel + 1) c r prev rows
                = bareiss fuel (c + 1) r prev rows := by
              simp [bareiss, h]
            rw [e] at hp
            exact hp
          have := ih hp'
          omega
      | some off =>
          have e : bareiss (fuel + 1) c r prev rows
              = c :: bareiss fuel (c + 1) (r + 1)
                  (getAtI c (rowAtI r (swapRowsI r (r + off) rows)))
                  (elimBelowI c r
                    (getAtI c (rowAtI r (swapRowsI r (r + off) rows))) prev
                    (rowAtI r (swapRowsI r (r + off) rows))
                    (swapRowsI r (r + off) rows)) := by
            simp [bareiss, h]
          rw [e] at hp
          cases hp with
          | head => omega
          | tail _ hp'' =>
              have := ih hp''
              omega

/-- The pivot list is pairwise strictly increasing — the exact
hypothesis shape the abstract stack model consumes. -/
theorem bareiss_pairwise_lt : ∀ {fuel c r : Nat} {prev : Int}
    {rows : List (List Int)},
    List.Pairwise (· < ·) (bareiss fuel c r prev rows) := by
  intro fuel
  induction fuel with
  | zero =>
      intro c r prev rows
      simp [bareiss]
  | succ fuel ih =>
      intro c r prev rows
      cases h : findPivotFrom c (rows.drop r) with
      | none =>
          have e : bareiss (fuel + 1) c r prev rows
              = bareiss fuel (c + 1) r prev rows := by
            simp [bareiss, h]
          rw [e]
          exact ih
      | some off =>
          have e : bareiss (fuel + 1) c r prev rows
              = c :: bareiss fuel (c + 1) (r + 1)
                  (getAtI c (rowAtI r (swapRowsI r (r + off) rows)))
                  (elimBelowI c r
                    (getAtI c (rowAtI r (swapRowsI r (r + off) rows))) prev
                    (rowAtI r (swapRowsI r (r + off) rows))
                    (swapRowsI r (r + off) rows)) := by
            simp [bareiss, h]
          rw [e]
          rw [List.pairwise_cons]
          constructor
          · intro y hy
            have := bareiss_ge hy
            omega
          · exact ih

/-- Pivot count is bounded by the fuel (column budget). -/
theorem bareiss_length_le : ∀ {fuel c r : Nat} {prev : Int}
    {rows : List (List Int)},
    (bareiss fuel c r prev rows).length ≤ fuel := by
  intro fuel
  induction fuel with
  | zero =>
      intro c r prev rows
      simp [bareiss]
  | succ fuel ih =>
      intro c r prev rows
      cases h : findPivotFrom c (rows.drop r) with
      | none =>
          have e : bareiss (fuel + 1) c r prev rows
              = bareiss fuel (c + 1) r prev rows := by
            simp [bareiss, h]
          rw [e]
          have := @ih (c + 1) r prev rows
          omega
      | some off =>
          have e : bareiss (fuel + 1) c r prev rows
              = c :: bareiss fuel (c + 1) (r + 1)
                  (getAtI c (rowAtI r (swapRowsI r (r + off) rows)))
                  (elimBelowI c r
                    (getAtI c (rowAtI r (swapRowsI r (r + off) rows))) prev
                    (rowAtI r (swapRowsI r (r + off) rows))
                    (swapRowsI r (r + off) rows)) := by
            simp [bareiss, h]
          rw [e]
          simp only [List.length_cons]
          have := @ih (c + 1) (r + 1)
            (getAtI c (rowAtI r (swapRowsI r (r + off) rows)))
            (elimBelowI c r
              (getAtI c (rowAtI r (swapRowsI r (r + off) rows))) prev
              (rowAtI r (swapRowsI r (r + off) rows))
              (swapRowsI r (r + off) rows))
          omega

/-- Corollary: `bareissPivots` of a nonempty matrix is pairwise
strictly increasing. -/
theorem bareissPivots_pairwise_lt (r0 : List Int) (rest : List (List Int)) :
    List.Pairwise (· < ·) (bareissPivots (r0 :: rest)) :=
  bareiss_pairwise_lt

/-- Corollary: every `bareissPivots` pivot of a nonempty matrix is a
column index below the row length (the column count). -/
theorem bareissPivots_lt (r0 : List Int) (rest : List (List Int))
    {p : Nat} (hp : p ∈ bareissPivots (r0 :: rest)) : p < r0.length := by
  have h := bareiss_lt hp
  omega

/-- Corollary: pivot count of a nonempty matrix is at most its
column count. -/
theorem bareissPivots_length_le (r0 : List Int) (rest : List (List Int)) :
    (bareissPivots (r0 :: rest)).length ≤ r0.length :=
  bareiss_length_le

/-- Decidable instances (kernel-checked, independent of the general
proofs above): pairwise-increasing on the permanent regressions. -/
theorem bareiss_pairwise_B : List.Pairwise (· < ·)
    (bareissPivots [[0, 1], [1, 0]]) := by decide

theorem bareiss_pairwise_110 : List.Pairwise (· < ·)
    (bareissPivots [[1, 1], [1, 0]]) := by decide

/-
Step 176 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, before `/-
Step 177 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-176 segment, before `/-
Step 178 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-177 segment, before `/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–177). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the RECURSION
LIFT for the zero-pattern argument, at row and pass level. Step 177
proved the scalar entry lemma (exact division by a nonzero divisor
preserves zeroness of a numerator). This segment proves the two
generic list lifts that carry a pointwise zero-equivalence through
one elimination pass:

  (1) `zipWith_zeroPattern_eq`: if two entry functions agree on
      zeroness for every pair, the rows they produce by `zipWith`
      have the same zero pattern.
  (2) `mapIdxI_zeroPattern_eq`: if two row functions agree on zero
      patterns row by row, the indexed passes they define have the
      same list of row zero patterns.
  (3) `elimBelow_zeroPattern_eq`: the corollary for the lab's actual
      passes — under the pointwise hypothesis that every Bareiss
      numerator vanishes iff its quotient by `prev` does (exactly
      what step 177 + the divisibility invariant supply entrywise),
      one `elimBelowI` pass and one `elimBelowQ` pass produce the
      same row zero patterns. NOTE the hypothesis is per-row: the
      factor is `getAtI c row`, the row's own entry, and the Q pass
      must use its OWN pivot value (the analogue's rows are scaled;
      using the other recursion's pivot breaks the zero pattern —
      computational counterexample recorded in step178-notes.md).

What is NOT proved here: the fuel recursion itself — that the
pointwise hypothesis of (3) is maintained at every step of
`bareiss`/`qbareiss` (that is the divisibility invariant, plus the
scaling relation between the two recursions' rows), and hence
`bareissPivots = qbareissPivots` universally. Those are the remaining
named items of rung 1′. Computational evidence (local, seed 178):
pass-level zero-pattern agreement 8000/8000 systems, 15,520
elimination passes, 54,141 rows.
First compile checks: the `zeroPattern` unfolding in the `zipWith`
induction (fallback: `simp only [zeroPattern, List.map_cons]` with
explicit equation lemmas), and the `if_pos`/`if_neg` split in (3)
(fallback: `split` + the two generic lemmas applied in each branch).
-/

/-- Zero pattern of an integer row: `true` exactly at zero entries. -/
def zeroPattern (row : List Int) : List Bool :=
  row.map (fun x => if x = 0 then true else false)

/-- Row-level lift: pointwise zeroness agreement of the entry
functions implies equal zero patterns of the zipped rows. -/
theorem zipWith_zeroPattern_eq {g h : Int → Int → Int} :
    ∀ (row prow : List Int), (∀ a b, g a b = 0 ↔ h a b = 0) →
      zeroPattern (row.zipWith g prow) = zeroPattern (row.zipWith h prow)
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: as, b :: bs, H => by
    have ih := zipWith_zeroPattern_eq as bs H
    have hab : (if g a b = 0 then true else false)
        = (if h a b = 0 then true else false) := by
      by_cases hz : g a b = 0
      · rw [if_pos hz, if_pos ((H a b).mp hz)]
      · rw [if_neg hz, if_neg (fun hh => hz ((H a b).mpr hh))]
    show (if g a b = 0 then true else false) :: zeroPattern (as.zipWith g bs)
        = (if h a b = 0 then true else false) :: zeroPattern (as.zipWith h bs)
    rw [hab, ih]

/-- Pass-level lift: row functions agreeing on zero patterns give
passes with equal lists of row zero patterns, at any start index. -/
theorem mapIdxI_zeroPattern_eq {f g : Nat → List Int → List Int}
    (H : ∀ j row, zeroPattern (f j row) = zeroPattern (g j row)) :
    ∀ (n : Nat) (rows : List (List Int)),
      (mapIdxI f n rows).map zeroPattern
        = (mapIdxI g n rows).map zeroPattern
  | _, [] => rfl
  | n, row :: rows => by
    have ih := mapIdxI_zeroPattern_eq H (n + 1) rows
    simp only [mapIdxI, List.map_cons, H n row, ih]

/-- One-pass corollary for the lab's two elimination passes: if every
Bareiss numerator for every row vanishes iff its exact quotient by
`prev` does, then one `elimBelowI` pass and one `elimBelowQ` pass
(with the same pivot value — each recursion's own, on its own rows)
yield the same row zero patterns. -/
theorem elimBelow_zeroPattern_eq {c r : Nat} {piv prev : Int}
    {prow : List Int}
    (H : ∀ (row : List Int) (a b : Int),
      (piv * a - getAtI c row * b) / prev = 0
        ↔ piv * a - getAtI c row * b = 0)
    (rows : List (List Int)) :
    (elimBelowI c r piv prev prow rows).map zeroPattern
      = (elimBelowQ c r piv prow rows).map zeroPattern := by
  apply mapIdxI_zeroPattern_eq
  intro j row
  by_cases hj : j > r
  · simp only [elimBelowI, elimBelowQ, hj, if_true]
    exact zipWith_zeroPattern_eq row prow (H row)
  · simp only [elimBelowI, elimBelowQ, hj, if_false]

/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–176). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the scalar heart
of the zero-pattern induction. Bareiss exact division: when prev ≠ 0
and prev divides the numerator x, the quotient x / prev vanishes iff
the numerator does. Entry-level form: for the Bareiss update
numerator piv*a - f*b, under prev ∣ piv*a - f*b and prev ≠ 0,
(piv*a - f*b) / prev = 0 ↔ piv*a - f*b = 0 — i.e. one elimination
step of `elimBelowI` and of the division-free `elimBelowQ` produce
entries with the SAME zero pattern, provided the divisibility
invariant holds. The invariant itself (prev divides every numerator
at every step — the Sylvester/Bareiss divisibility fact) is NOT
proved here; computationally it held in 8000/8000 random systems,
87,470/87,470 numerator entries (local, seed 177), with full
zero-pattern agreement after every step. Lifting the entry lemma
through the recursion, and proving the divisibility invariant, are
the remaining rungs — NOT claimed.
First compile check: `Int.mul_ediv_cancel_left` name/signature in
core Lean 4.35.0; fallback `Int.ediv_mul_cancel` / omega-assisted
forms if it differs.
-/

/-- Scalar zero-pattern lemma for exact division. -/
theorem div_zero_iff_of_dvd {prev x : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ x) : x / prev = 0 ↔ x = 0 := by
  obtain ⟨k, hk⟩ := hdvd
  have hdiv : x / prev = k := by
    rw [hk]
    exact Int.mul_ediv_cancel_left k hprev
  constructor
  · intro h
    rw [hdiv] at h
    rw [hk, h]
    omega
  · intro h
    rw [h]
    exact Int.zero_ediv prev

/-- Entry-level form for one Bareiss update numerator. -/
theorem bareiss_entry_zero_iff {prev piv a f b : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ piv * a - f * b) :
    (piv * a - f * b) / prev = 0 ↔ piv * a - f * b = 0 :=
  div_zero_iff_of_dvd hprev hdvd

/-- The pivot entry itself is untouched by the prev-division question:
a nonzero numerator with exact division stays nonzero after division
(contrapositive form, the direction pivot search consumes). -/
theorem bareiss_entry_ne_of_ne {prev piv a f b : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ piv * a - f * b) (hne : piv * a - f * b ≠ 0) :
    (piv * a - f * b) / prev ≠ 0 :=
  fun h => hne ((bareiss_entry_zero_iff hprev hdvd).mp h)

/-
Step 178 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-177 segment, before `/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–177). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the RECURSION
LIFT for the zero-pattern argument, at row and pass level. Step 177
proved the scalar entry lemma (exact division by a nonzero divisor
preserves zeroness of a numerator). This segment proves the two
generic list lifts that carry a pointwise zero-equivalence through
one elimination pass:

  (1) `zipWith_zeroPattern_eq`: if two entry functions agree on
      zeroness for every pair, the rows they produce by `zipWith`
      have the same zero pattern.
  (2) `mapIdxI_zeroPattern_eq`: if two row functions agree on zero
      patterns row by row, the indexed passes they define have the
      same list of row zero patterns.
  (3) `elimBelow_zeroPattern_eq`: the corollary for the lab's actual
      passes — under the pointwise hypothesis that every Bareiss
      numerator vanishes iff its quotient by `prev` does (exactly
      what step 177 + the divisibility invariant supply entrywise),
      one `elimBelowI` pass and one `elimBelowQ` pass produce the
      same row zero patterns. NOTE the hypothesis is per-row: the
      factor is `getAtI c row`, the row's own entry, and the Q pass
      must use its OWN pivot value (the analogue's rows are scaled;
      using the other recursion's pivot breaks the zero pattern —
      computational counterexample recorded in step178-notes.md).

What is NOT proved here: the fuel recursion itself — that the
pointwise hypothesis of (3) is maintained at every step of
`bareiss`/`qbareiss` (that is the divisibility invariant, plus the
scaling relation between the two recursions' rows), and hence
`bareissPivots = qbareissPivots` universally. Those are the remaining
named items of rung 1′. Computational evidence (local, seed 178):
pass-level zero-pattern agreement 8000/8000 systems, 15,520
elimination passes, 54,141 rows.
First compile checks: the `zeroPattern` unfolding in the `zipWith`
induction (fallback: `simp only [zeroPattern, List.map_cons]` with
explicit equation lemmas), and the `if_pos`/`if_neg` split in (3)
(fallback: `split` + the two generic lemmas applied in each branch).
-/

/-- Zero pattern of an integer row: `true` exactly at zero entries. -/
def zeroPattern (row : List Int) : List Bool :=
  row.map (fun x => if x = 0 then true else false)

/-- Row-level lift: pointwise zeroness agreement of the entry
functions implies equal zero patterns of the zipped rows. -/
theorem zipWith_zeroPattern_eq {g h : Int → Int → Int} :
    ∀ (row prow : List Int), (∀ a b, g a b = 0 ↔ h a b = 0) →
      zeroPattern (row.zipWith g prow) = zeroPattern (row.zipWith h prow)
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: as, b :: bs, H => by
    have ih := zipWith_zeroPattern_eq as bs H
    have hab : (if g a b = 0 then true else false)
        = (if h a b = 0 then true else false) := by
      by_cases hz : g a b = 0
      · rw [if_pos hz, if_pos ((H a b).mp hz)]
      · rw [if_neg hz, if_neg (fun hh => hz ((H a b).mpr hh))]
    show (if g a b = 0 then true else false) :: zeroPattern (as.zipWith g bs)
        = (if h a b = 0 then true else false) :: zeroPattern (as.zipWith h bs)
    rw [hab, ih]

/-- Pass-level lift: row functions agreeing on zero patterns give
passes with equal lists of row zero patterns, at any start index. -/
theorem mapIdxI_zeroPattern_eq {f g : Nat → List Int → List Int}
    (H : ∀ j row, zeroPattern (f j row) = zeroPattern (g j row)) :
    ∀ (n : Nat) (rows : List (List Int)),
      (mapIdxI f n rows).map zeroPattern
        = (mapIdxI g n rows).map zeroPattern
  | _, [] => rfl
  | n, row :: rows => by
    have ih := mapIdxI_zeroPattern_eq H (n + 1) rows
    simp only [mapIdxI, List.map_cons, H n row, ih]

/-- One-pass corollary for the lab's two elimination passes: if every
Bareiss numerator for every row vanishes iff its exact quotient by
`prev` does, then one `elimBelowI` pass and one `elimBelowQ` pass
(with the same pivot value — each recursion's own, on its own rows)
yield the same row zero patterns. -/
theorem elimBelow_zeroPattern_eq {c r : Nat} {piv prev : Int}
    {prow : List Int}
    (H : ∀ (row : List Int) (a b : Int),
      (piv * a - getAtI c row * b) / prev = 0
        ↔ piv * a - getAtI c row * b = 0)
    (rows : List (List Int)) :
    (elimBelowI c r piv prev prow rows).map zeroPattern
      = (elimBelowQ c r piv prow rows).map zeroPattern := by
  apply mapIdxI_zeroPattern_eq
  intro j row
  by_cases hj : j > r
  · simp only [elimBelowI, elimBelowQ, hj, if_true]
    exact zipWith_zeroPattern_eq row prow (H row)
  · simp only [elimBelowI, elimBelowQ, hj, if_false]

/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean 4.35.0 only; no Mathlib, no
sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (no local Lean
toolchain; prod4 deployment flagged for main-chat execution, in the
queue after steps 171–175). The install script restores the file on
compile failure, following the established step pattern.

Purpose (adopted directive A.3, rank-half rung 1′): the division-free
analogue of Bareiss elimination. `elimBelowQ` drops the exact division
by `prev` (update `piv * a - f * b`, no `/ prev`); `qbareiss` mirrors
`bareiss` step for step otherwise. Rung 1′ strategy: pivots are a
zero-pattern property — for exact Bareiss division with prev ≠ 0,
(piv*a - f*b) / prev = 0 iff piv*a - f*b = 0 — so the two recursions
should produce identical pivot lists, and the Q-analogue's row span
over Q is preserved by construction (each updated row is a Q-linear
combination with pivot coefficient piv ≠ 0 on the pivot row), letting
the rank half avoid the Sylvester divisibility sub-lemma.

What this segment proves NOW: nothing universal. It defines the
analogue and kernel-checks (`decide`) the pivot-list equality
qbareissPivots = bareissPivots on the permanent regressions plus two
multi-step matrices that exercise genuine Bareiss division
([[2,3],[4,5]] with prev = 2 at step 2; [[2,4,6],[1,1,1],[3,0,2]]).
The universal zero-pattern induction is the NEXT rung and is NOT
claimed here. Computational evidence (local, seed 176): integer
Bareiss == division-free analogue on 8000/8000 random matrices and
500/500 observability stacks.
-/

/-- One division-free elimination pass below pivot row `r`:
row_j := piv * row_j - row_j[c] * prow (no division by prev). -/
def elimBelowQ (c r : Nat) (piv : Int) (prow : List Int)
    (rows : List (List Int)) : List (List Int) :=
  mapIdxI (fun j row =>
    if j > r then
      row.zipWith (fun a b => piv * a - getAtI c row * b) prow
    else row) 0 rows

/-- Division-free Bareiss pivot extraction: mirrors `bareiss` with
`elimBelowQ`; no `prev` is tracked because no division occurs. -/
def qbareiss : Nat → Nat → Nat → List (List Int) → List Nat
  | 0, _, _, _ => []
  | fuel + 1, c, r, rows =>
    match findPivotFrom c (rows.drop r) with
    | none => qbareiss fuel (c + 1) r rows
    | some off =>
      let rows1 := swapRowsI r (r + off) rows
      let piv := getAtI c (rowAtI r rows1)
      let rows2 := elimBelowQ c r piv (rowAtI r rows1) rows1
      c :: qbareiss fuel (c + 1) (r + 1) rows2

/-- Pivot columns under the division-free analogue. -/
def qbareissPivots (rows : List (List Int)) : List Nat :=
  match rows with
  | [] => []
  | r0 :: _ => qbareiss r0.length 0 0 rows

/-- Rung 1′ finite kernel checks: the division-free analogue yields
exactly the integer Bareiss pivot list on the permanent regressions. -/
theorem qbareiss_eq_A : qbareissPivots [[1, 0], [1, 0]]
    = bareissPivots [[1, 0], [1, 0]] := by decide

theorem qbareiss_eq_B : qbareissPivots [[0, 1], [1, 0]]
    = bareissPivots [[0, 1], [1, 0]] := by decide

theorem qbareiss_eq_110 : qbareissPivots [[1, 1], [1, 0]]
    = bareissPivots [[1, 1], [1, 0]] := by decide

theorem qbareiss_eq_empty : qbareissPivots ([] : List (List Int))
    = bareissPivots [] := by decide

theorem qbareiss_eq_zero_row : qbareissPivots [[0, 0, 0]]
    = bareissPivots [[0, 0, 0]] := by decide

theorem qbareiss_eq_single : qbareissPivots [[0, 1]]
    = bareissPivots [[0, 1]] := by decide

/-- Multi-step check exercising genuine division (prev = 2):
both recursions give [0, 1]. -/
theorem qbareiss_eq_2345 : qbareissPivots [[2, 3], [4, 5]]
    = bareissPivots [[2, 3], [4, 5]] := by decide

/-- Three-pivot multi-step check: both recursions give [0, 1, 2]. -/
theorem qbareiss_eq_3x3 : qbareissPivots [[2, 4, 6], [1, 1, 1], [3, 0, 2]]
    = bareissPivots [[2, 4, 6], [1, 1, 1], [3, 0, 2]] := by decide

/-- The analogue's own pivot values on the two counterexamples. -/
theorem qbareiss_counterexampleA : qbareissPivots [[1, 0], [1, 0]] = [0] := by
  decide

theorem qbareiss_counterexampleB : qbareissPivots [[0, 1], [1, 0]] = [0, 1] := by
  decide

/-
Step 177 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-176 segment, before `/-
Step 178 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-177 segment, before `/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–177). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the RECURSION
LIFT for the zero-pattern argument, at row and pass level. Step 177
proved the scalar entry lemma (exact division by a nonzero divisor
preserves zeroness of a numerator). This segment proves the two
generic list lifts that carry a pointwise zero-equivalence through
one elimination pass:

  (1) `zipWith_zeroPattern_eq`: if two entry functions agree on
      zeroness for every pair, the rows they produce by `zipWith`
      have the same zero pattern.
  (2) `mapIdxI_zeroPattern_eq`: if two row functions agree on zero
      patterns row by row, the indexed passes they define have the
      same list of row zero patterns.
  (3) `elimBelow_zeroPattern_eq`: the corollary for the lab's actual
      passes — under the pointwise hypothesis that every Bareiss
      numerator vanishes iff its quotient by `prev` does (exactly
      what step 177 + the divisibility invariant supply entrywise),
      one `elimBelowI` pass and one `elimBelowQ` pass produce the
      same row zero patterns. NOTE the hypothesis is per-row: the
      factor is `getAtI c row`, the row's own entry, and the Q pass
      must use its OWN pivot value (the analogue's rows are scaled;
      using the other recursion's pivot breaks the zero pattern —
      computational counterexample recorded in step178-notes.md).

What is NOT proved here: the fuel recursion itself — that the
pointwise hypothesis of (3) is maintained at every step of
`bareiss`/`qbareiss` (that is the divisibility invariant, plus the
scaling relation between the two recursions' rows), and hence
`bareissPivots = qbareissPivots` universally. Those are the remaining
named items of rung 1′. Computational evidence (local, seed 178):
pass-level zero-pattern agreement 8000/8000 systems, 15,520
elimination passes, 54,141 rows.
First compile checks: the `zeroPattern` unfolding in the `zipWith`
induction (fallback: `simp only [zeroPattern, List.map_cons]` with
explicit equation lemmas), and the `if_pos`/`if_neg` split in (3)
(fallback: `split` + the two generic lemmas applied in each branch).
-/

/-- Zero pattern of an integer row: `true` exactly at zero entries. -/
def zeroPattern (row : List Int) : List Bool :=
  row.map (fun x => if x = 0 then true else false)

/-- Row-level lift: pointwise zeroness agreement of the entry
functions implies equal zero patterns of the zipped rows. -/
theorem zipWith_zeroPattern_eq {g h : Int → Int → Int} :
    ∀ (row prow : List Int), (∀ a b, g a b = 0 ↔ h a b = 0) →
      zeroPattern (row.zipWith g prow) = zeroPattern (row.zipWith h prow)
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: as, b :: bs, H => by
    have ih := zipWith_zeroPattern_eq as bs H
    have hab : (if g a b = 0 then true else false)
        = (if h a b = 0 then true else false) := by
      by_cases hz : g a b = 0
      · rw [if_pos hz, if_pos ((H a b).mp hz)]
      · rw [if_neg hz, if_neg (fun hh => hz ((H a b).mpr hh))]
    show (if g a b = 0 then true else false) :: zeroPattern (as.zipWith g bs)
        = (if h a b = 0 then true else false) :: zeroPattern (as.zipWith h bs)
    rw [hab, ih]

/-- Pass-level lift: row functions agreeing on zero patterns give
passes with equal lists of row zero patterns, at any start index. -/
theorem mapIdxI_zeroPattern_eq {f g : Nat → List Int → List Int}
    (H : ∀ j row, zeroPattern (f j row) = zeroPattern (g j row)) :
    ∀ (n : Nat) (rows : List (List Int)),
      (mapIdxI f n rows).map zeroPattern
        = (mapIdxI g n rows).map zeroPattern
  | _, [] => rfl
  | n, row :: rows => by
    have ih := mapIdxI_zeroPattern_eq H (n + 1) rows
    simp only [mapIdxI, List.map_cons, H n row, ih]

/-- One-pass corollary for the lab's two elimination passes: if every
Bareiss numerator for every row vanishes iff its exact quotient by
`prev` does, then one `elimBelowI` pass and one `elimBelowQ` pass
(with the same pivot value — each recursion's own, on its own rows)
yield the same row zero patterns. -/
theorem elimBelow_zeroPattern_eq {c r : Nat} {piv prev : Int}
    {prow : List Int}
    (H : ∀ (row : List Int) (a b : Int),
      (piv * a - getAtI c row * b) / prev = 0
        ↔ piv * a - getAtI c row * b = 0)
    (rows : List (List Int)) :
    (elimBelowI c r piv prev prow rows).map zeroPattern
      = (elimBelowQ c r piv prow rows).map zeroPattern := by
  apply mapIdxI_zeroPattern_eq
  intro j row
  by_cases hj : j > r
  · simp only [elimBelowI, elimBelowQ, hj, if_true]
    exact zipWith_zeroPattern_eq row prow (H row)
  · simp only [elimBelowI, elimBelowQ, hj, if_false]

/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–176). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the scalar heart
of the zero-pattern induction. Bareiss exact division: when prev ≠ 0
and prev divides the numerator x, the quotient x / prev vanishes iff
the numerator does. Entry-level form: for the Bareiss update
numerator piv*a - f*b, under prev ∣ piv*a - f*b and prev ≠ 0,
(piv*a - f*b) / prev = 0 ↔ piv*a - f*b = 0 — i.e. one elimination
step of `elimBelowI` and of the division-free `elimBelowQ` produce
entries with the SAME zero pattern, provided the divisibility
invariant holds. The invariant itself (prev divides every numerator
at every step — the Sylvester/Bareiss divisibility fact) is NOT
proved here; computationally it held in 8000/8000 random systems,
87,470/87,470 numerator entries (local, seed 177), with full
zero-pattern agreement after every step. Lifting the entry lemma
through the recursion, and proving the divisibility invariant, are
the remaining rungs — NOT claimed.
First compile check: `Int.mul_ediv_cancel_left` name/signature in
core Lean 4.35.0; fallback `Int.ediv_mul_cancel` / omega-assisted
forms if it differs.
-/

/-- Scalar zero-pattern lemma for exact division. -/
theorem div_zero_iff_of_dvd {prev x : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ x) : x / prev = 0 ↔ x = 0 := by
  obtain ⟨k, hk⟩ := hdvd
  have hdiv : x / prev = k := by
    rw [hk]
    exact Int.mul_ediv_cancel_left k hprev
  constructor
  · intro h
    rw [hdiv] at h
    rw [hk, h]
    omega
  · intro h
    rw [h]
    exact Int.zero_ediv prev

/-- Entry-level form for one Bareiss update numerator. -/
theorem bareiss_entry_zero_iff {prev piv a f b : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ piv * a - f * b) :
    (piv * a - f * b) / prev = 0 ↔ piv * a - f * b = 0 :=
  div_zero_iff_of_dvd hprev hdvd

/-- The pivot entry itself is untouched by the prev-division question:
a nonzero numerator with exact division stays nonzero after division
(contrapositive form, the direction pivot search consumes). -/
theorem bareiss_entry_ne_of_ne {prev piv a f b : Int} (hprev : prev ≠ 0)
    (hdvd : prev ∣ piv * a - f * b) (hne : piv * a - f * b ≠ 0) :
    (piv * a - f * b) / prev ≠ 0 :=
  fun h => hne ((bareiss_entry_zero_iff hprev hdvd).mp h)

/-
Step 178 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-177 segment, before `/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–177). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the RECURSION
LIFT for the zero-pattern argument, at row and pass level. Step 177
proved the scalar entry lemma (exact division by a nonzero divisor
preserves zeroness of a numerator). This segment proves the two
generic list lifts that carry a pointwise zero-equivalence through
one elimination pass:

  (1) `zipWith_zeroPattern_eq`: if two entry functions agree on
      zeroness for every pair, the rows they produce by `zipWith`
      have the same zero pattern.
  (2) `mapIdxI_zeroPattern_eq`: if two row functions agree on zero
      patterns row by row, the indexed passes they define have the
      same list of row zero patterns.
  (3) `elimBelow_zeroPattern_eq`: the corollary for the lab's actual
      passes — under the pointwise hypothesis that every Bareiss
      numerator vanishes iff its quotient by `prev` does (exactly
      what step 177 + the divisibility invariant supply entrywise),
      one `elimBelowI` pass and one `elimBelowQ` pass produce the
      same row zero patterns. NOTE the hypothesis is per-row: the
      factor is `getAtI c row`, the row's own entry, and the Q pass
      must use its OWN pivot value (the analogue's rows are scaled;
      using the other recursion's pivot breaks the zero pattern —
      computational counterexample recorded in step178-notes.md).

What is NOT proved here: the fuel recursion itself — that the
pointwise hypothesis of (3) is maintained at every step of
`bareiss`/`qbareiss` (that is the divisibility invariant, plus the
scaling relation between the two recursions' rows), and hence
`bareissPivots = qbareissPivots` universally. Those are the remaining
named items of rung 1′. Computational evidence (local, seed 178):
pass-level zero-pattern agreement 8000/8000 systems, 15,520
elimination passes, 54,141 rows.
First compile checks: the `zeroPattern` unfolding in the `zipWith`
induction (fallback: `simp only [zeroPattern, List.map_cons]` with
explicit equation lemmas), and the `if_pos`/`if_neg` split in (3)
(fallback: `split` + the two generic lemmas applied in each branch).
-/

/-- Zero pattern of an integer row: `true` exactly at zero entries. -/
def zeroPattern (row : List Int) : List Bool :=
  row.map (fun x => if x = 0 then true else false)

/-- Row-level lift: pointwise zeroness agreement of the entry
functions implies equal zero patterns of the zipped rows. -/
theorem zipWith_zeroPattern_eq {g h : Int → Int → Int} :
    ∀ (row prow : List Int), (∀ a b, g a b = 0 ↔ h a b = 0) →
      zeroPattern (row.zipWith g prow) = zeroPattern (row.zipWith h prow)
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: as, b :: bs, H => by
    have ih := zipWith_zeroPattern_eq as bs H
    have hab : (if g a b = 0 then true else false)
        = (if h a b = 0 then true else false) := by
      by_cases hz : g a b = 0
      · rw [if_pos hz, if_pos ((H a b).mp hz)]
      · rw [if_neg hz, if_neg (fun hh => hz ((H a b).mpr hh))]
    show (if g a b = 0 then true else false) :: zeroPattern (as.zipWith g bs)
        = (if h a b = 0 then true else false) :: zeroPattern (as.zipWith h bs)
    rw [hab, ih]

/-- Pass-level lift: row functions agreeing on zero patterns give
passes with equal lists of row zero patterns, at any start index. -/
theorem mapIdxI_zeroPattern_eq {f g : Nat → List Int → List Int}
    (H : ∀ j row, zeroPattern (f j row) = zeroPattern (g j row)) :
    ∀ (n : Nat) (rows : List (List Int)),
      (mapIdxI f n rows).map zeroPattern
        = (mapIdxI g n rows).map zeroPattern
  | _, [] => rfl
  | n, row :: rows => by
    have ih := mapIdxI_zeroPattern_eq H (n + 1) rows
    simp only [mapIdxI, List.map_cons, H n row, ih]

/-- One-pass corollary for the lab's two elimination passes: if every
Bareiss numerator for every row vanishes iff its exact quotient by
`prev` does, then one `elimBelowI` pass and one `elimBelowQ` pass
(with the same pivot value — each recursion's own, on its own rows)
yield the same row zero patterns. -/
theorem elimBelow_zeroPattern_eq {c r : Nat} {piv prev : Int}
    {prow : List Int}
    (H : ∀ (row : List Int) (a b : Int),
      (piv * a - getAtI c row * b) / prev = 0
        ↔ piv * a - getAtI c row * b = 0)
    (rows : List (List Int)) :
    (elimBelowI c r piv prev prow rows).map zeroPattern
      = (elimBelowQ c r piv prow rows).map zeroPattern := by
  apply mapIdxI_zeroPattern_eq
  intro j row
  by_cases hj : j > r
  · simp only [elimBelowI, elimBelowQ, hj, if_true]
    exact zipWith_zeroPattern_eq row prow (H row)
  · simp only [elimBelowI, elimBelowQ, hj, if_false]

/-
Step 179c — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-178 segment, before `/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: 179c fix of 179b (show+rw cons case) — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–178). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): the ROW-SCALING
relation the step-178 counterexample showed is load-bearing.
Computational finding (local, seed 179, step179-notes.md): after
every elimination pass, each division-free (Q) row is a NONZERO
INTEGER multiple of the corresponding Bareiss row — 8000/8000
systems, 15,400 passes, 221,769 post-pass entries, every per-row
ratio a single nonzero integer, zero entries matching exactly.
Per-row nonzero scaling preserves (a) each row's zero pattern and
(b) pivot search, which only tests zeroness of one column entry per
row. This segment formalizes exactly those two preservation facts:

  (1) `getAtI_map_mul`: scaling a row scales every structural entry.
  (2) `getAtI_map_mul_zero_iff`: for s ≠ 0, the scaled entry vanishes
      iff the original does.
  (3) `zeroPattern_map_mul_eq`: a nonzero-scaled row has the same
      zero pattern.
  (4) `RowScaled`: the per-row relation (each row scaled by its OWN
      nonzero integer — the ratios differ per row, cf. the step-178
      matrix, where post-pass ratios were 1, -1 and -12 in one state).
  (5) `rowScaled_zeroPatterns_eq` and
      `findPivotFrom_eq_of_rowScaled`: pivot search and the full
      zero-pattern list are invariant under the relation.

What is NOT proved here: that one paired elimBelowI/elimBelowQ step
PRESERVES RowScaled (the update algebra: new ratio = old row ratio
times the pivot ratio, using each recursion's own pivot — the
remaining rung-1′ item, together with the fuel induction combining
(5) with preservation and step 177's divisibility invariant).
First compile checks: `mul_eq_zero` for Int in (2) (fallbacks:
`Int.mul_eq_zero`, or case split + `omega`); the `simp only
[findPivotFrom, h0, ih]` step in the zero branch of (5)'s pivot
lemma (fallback: `rw [findPivotFrom, if_pos h0, ih]` unfolding the
head equation manually, and `if_neg` in the nonzero branch).
-/

/-- Scaling a row by `s` scales every structural entry by `s`. -/
theorem getAtI_map_mul (s : Int) :
    ∀ (c : Nat) (row : List Int),
      getAtI c (row.map (fun x => s * x)) = s * getAtI c row
  | _, [] => by simp [getAtI]
  | 0, _ :: _ => rfl
  | n + 1, _ :: xs => getAtI_map_mul s n xs

/-- For a nonzero scalar, a scaled entry vanishes iff the original
does. -/
theorem getAtI_map_mul_zero_iff {s : Int} (hs : s ≠ 0) (c : Nat)
    (row : List Int) :
    getAtI c (row.map (fun x => s * x)) = 0 ↔ getAtI c row = 0 := by
  rw [getAtI_map_mul]
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hs0 | h0
    · exact absurd hs0 hs
    · exact h0
  · intro h
    rw [h, Int.mul_zero]

/-- A nonzero-scaled row has the same zero pattern. -/
theorem zeroPattern_map_mul_eq {s : Int} (hs : s ≠ 0) :
    ∀ (row : List Int),
      zeroPattern (row.map (fun x => s * x)) = zeroPattern row
  | [] => rfl
  | a :: as => by
    have ih := zeroPattern_map_mul_eq hs as
    have hab : (if s * a = 0 then true else false)
        = (if a = 0 then true else false) := by
      by_cases hz : a = 0
      · rw [if_pos hz, if_pos (by rw [hz, Int.mul_zero])]
      · rw [if_neg hz, if_neg (fun hh => hz ((Int.mul_eq_zero.mp hh).resolve_left hs))]
    show (if s * a = 0 then true else false) :: zeroPattern (List.map (fun x => s * x) as)
        = (if a = 0 then true else false) :: zeroPattern as
    rw [hab, ih]

/-- Per-row scaling relation: two row lists of the same shape where
each second row is the corresponding first row scaled by its own
nonzero integer. This is the invariant the paired Bareiss /
division-free recursions maintain after every pass (computationally
verified, seed 179); preservation under one paired pass is the
remaining rung-1′ item. -/
inductive RowScaled : List (List Int) → List (List Int) → Prop where
  | nil : RowScaled [] []
  | cons {s : Int} (hs : s ≠ 0) {r1 r2 : List Int}
      (hr : r2 = r1.map (fun x => s * x)) {t1 t2 : List (List Int)}
      (ht : RowScaled t1 t2) : RowScaled (r1 :: t1) (r2 :: t2)

/-- Row-scaled lists have identical lists of row zero patterns. -/
theorem rowScaled_zeroPatterns_eq :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      rows1.map zeroPattern = rows2.map zeroPattern
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons hs hr ht => by
    have ih := rowScaled_zeroPatterns_eq ht
    simp only [List.map_cons, ih, hr, zeroPattern_map_mul_eq hs]

/-- Pivot search is invariant under per-row nonzero scaling: it only
tests zeroness of the column-`c` entry of each row in turn. -/
theorem findPivotFrom_eq_of_rowScaled (c : Nat) :
    ∀ {rows1 rows2 : List (List Int)}, RowScaled rows1 rows2 →
      findPivotFrom c rows1 = findPivotFrom c rows2
  | _, _, RowScaled.nil => rfl
  | _, _, RowScaled.cons (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := findPivotFrom_eq_of_rowScaled c ht
    by_cases h0 : getAtI c r1 = 0
    · have h0' : getAtI c r2 = 0 := by
        rw [hr]
        exact (getAtI_map_mul_zero_iff hs c r1).mpr h0
      simp only [findPivotFrom, h0, h0', if_true, ih]
    · have h0' : getAtI c r2 ≠ 0 := by
        rw [hr]
        exact fun hh => h0 ((getAtI_map_mul_zero_iff hs c r1).mp hh)
      simp only [findPivotFrom, h0, h0', if_false]

/-
Step 180 — APPEND SEGMENT for lean/BareissPivots.lean (inside namespace
DuoProj, after the step-179 segment, before `end DuoProj`). Core Lean
4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
STATUS: STAGED, UNVERIFIED — not compiled anywhere yet (prod4
deployment flagged for main-chat execution, queue after steps
171–179). The install script restores the file on compile failure.

Purpose (adopted directive A.3, rank-half rung 1′): PRESERVATION of
the step-179 `RowScaled` relation under one PAIRED elimination pass —
the item steps 178/179 left named. Computational finding (local,
seed 180, step180-notes.md): after a paired pass, every updated row's
new ratio is exactly s * s_p * prev, where s is the row's old ratio,
s_p the pivot row's ratio and prev the Bareiss divisor; untouched
rows keep their ratio. Verified 8000/8000 systems, 50,029 row checks,
18,829 updated-row checks, permanent regressions included.

The algebra, entrywise: with rowQ = s • rowI, prowQ = s_p • prowI,
pivQ = s_p * pivI (pivot search entry scales, by step 179's
`getAtI_map_mul`) and fQ = s * fI, the Q update numerator is
  pivQ * (s*a) - fQ * (s_p*b) = s * s_p * (pivI*a - fI*b),
and under prev ∣ pivI*a - fI*b with prev ≠ 0 the Bareiss entry is the
exact quotient, so the Q entry equals (s * s_p * prev) times the
Bareiss entry. Hence the updated row is scaled by s * s_p * prev ≠ 0.

Contents:
  (1) `zipWith_update_scaled`: the entrywise/row form above.
  (2) `elimBelow_rowScaled`: the pass form — `RowScaled` is preserved
      by `elimBelowI`/`elimBelowQ` run as a pair, each with its OWN
      pivot value and pivot row, under the pointwise divisibility
      hypothesis (step 177 + the Sylvester invariant supply it in the
      recursion; the invariant itself is NOT proved here).

What is NOT proved here: the divisibility invariant, and the fuel
induction combining preservation + step 179's pivot-search invariance
into `bareissPivots = qbareissPivots` universally. Those are the last
two named rung-1′ items.
First compile checks: `ring` availability in core Lean 4.35.0 after
the division is eliminated via the dvd witness (fallback: explicit
`calc` with Int.mul_assoc / Int.mul_comm / Int.mul_left_comm
rewrites); `Int.mul_ediv_cancel_left` signature (same check as step
177 named); the `mapIdxI` unfold in (2) (fallback: `show` with the
definitional equation, as in step 178's patterns); and the
`RowScaled.cons` unification against the `mapIdxI` head in (2) — if
definitional unfolding of the `if n > r` head is not automatic,
`simp only [mapIdxI, if_pos hj]` (resp. `if_neg hj`) on the goal
before the `exact`, and drop the `hj` simp set from the tail
arguments (the tails carry no `if`).
-/

/-- Row form of preservation: one updated row of the Q pass is the
corresponding Bareiss-updated row scaled by `s * sp * prev`, provided
the Bareiss divisor exactly divides every numerator. -/
theorem zipWith_update_scaled {s sp prev pivI fI : Int}
    (hprev : prev ≠ 0)
    (Hdiv : ∀ a b, prev ∣ pivI * a - fI * b) :
    ∀ (row prow : List Int),
      (row.map (fun x => s * x)).zipWith
          (fun a b => (sp * pivI) * a - (s * fI) * b)
          (prow.map (fun x => sp * x))
        = ((row.zipWith (fun a b => (pivI * a - fI * b) / prev) prow).map
            (fun x => (s * sp * prev) * x))
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: as, b :: bs => by
    have ih := zipWith_update_scaled (s := s) (sp := sp) hprev Hdiv as bs
    obtain ⟨k, hk⟩ := Hdiv a b
    have hdiv : (pivI * a - fI * b) / prev = k := by
      rw [hk]; exact Int.mul_ediv_cancel_left k hprev
    have hentry : (sp * pivI) * (s * a) - (s * fI) * (sp * b)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) := by
      rw [hdiv]
      have h1 : (sp * pivI) * (s * a) = (s * sp) * (pivI * a) := by
        rw [Int.mul_assoc sp pivI (s * a), ← Int.mul_assoc pivI s a,
          Int.mul_comm pivI s, Int.mul_assoc s pivI a,
          ← Int.mul_assoc sp s (pivI * a), Int.mul_comm sp s]
      have h2 : (s * fI) * (sp * b) = (s * sp) * (fI * b) := by
        rw [Int.mul_assoc s fI (sp * b), ← Int.mul_assoc fI sp b,
          Int.mul_comm fI sp, Int.mul_assoc sp fI b,
          ← Int.mul_assoc s sp (fI * b)]
      rw [h1, h2, ← Int.mul_sub, hk]
      exact (Int.mul_assoc (s * sp) prev k).symm
    show ((sp * pivI) * (s * a) - (s * fI) * (sp * b)) ::
          List.zipWith (fun a b => sp * pivI * a - s * fI * b)
            (List.map (fun x => s * x) as) (List.map (fun x => sp * x) bs)
        = (s * sp * prev) * ((pivI * a - fI * b) / prev) ::
          List.map (fun x => s * sp * prev * x)
            (List.zipWith (fun a b => (pivI * a - fI * b) / prev) as bs)
    rw [hentry, ih]

/-- Pass form: `RowScaled` is preserved by one paired elimination
pass. The Q pass uses its own pivot value `sp * pivI` and its own
(scaled) pivot row; the Bareiss pass uses `pivI`, divisor `prev ≠ 0`
and the pointwise divisibility hypothesis. Untouched rows (index
≤ r) keep their scaling; updated rows get scaling `s * sp * prev`. -/
theorem elimBelow_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI : List Int}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b) :
    ∀ (n : Nat) {rowsI rowsQ : List (List Int)},
      RowScaled rowsI rowsQ →
      RowScaled
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (pivI * a - getAtI c row * b) / prev)
              prowI else row) n rowsI)
        (mapIdxI (fun j row => if j > r then
            row.zipWith (fun a b => (sp * pivI) * a - getAtI c row * b)
              (prowI.map (fun x => sp * x)) else row) n rowsQ)
  | _, _, _, RowScaled.nil => RowScaled.nil
  | n, _ :: _, _ :: _, RowScaled.cons (s := s) (r1 := r1) (r2 := r2) hs hr ht => by
    have ih := elimBelow_rowScaled (r := r) (prowI := prowI) hprev hsp Hdiv (n + 1) ht
    by_cases hj : n > r
    · have hfq : getAtI c r2 = s * getAtI c r1 := by
        rw [hr]; exact getAtI_map_mul s c r1
      -- the Q row's own column entry is the scaled Bareiss entry
      have hzip : r2.zipWith
            (fun a b => (sp * pivI) * a - getAtI c r2 * b)
            (prowI.map (fun x => sp * x))
          = (r1.zipWith (fun a b => (pivI * a - getAtI c r1 * b) / prev)
              prowI).map (fun x => (s * sp * prev) * x) := by
        have h := zipWith_update_scaled (s := s) (sp := sp)
          (prev := prev) (pivI := pivI) (fI := getAtI c r1) hprev
          (Hdiv r1) r1 prowI
        have h2 : r2.zipWith
              (fun a b => (sp * pivI) * a - getAtI c r2 * b)
              (prowI.map (fun x => sp * x))
            = (r1.map (fun x => s * x)).zipWith
              (fun a b => (sp * pivI) * a - (s * getAtI c r1) * b)
              (prowI.map (fun x => sp * x)) := by
          rw [hfq, hr]
        exact h2.trans h
      simp only [mapIdxI, hj, ite_true]
      exact RowScaled.cons (s := s * sp * prev)
        (Int.mul_ne_zero (Int.mul_ne_zero hs hsp) hprev) hzip ih
    · simp only [mapIdxI, hj, ite_false]
      exact RowScaled.cons hs hr ih

/-- Named corollary in the lab's own pass vocabulary: one paired
`elimBelowI` / `elimBelowQ` pass (Q pivot value `sp * pivI`, Q pivot
row the `sp`-scaling of the Bareiss pivot row) preserves `RowScaled`,
under the same hypotheses. -/
theorem elimBelowI_Q_rowScaled {c r : Nat} {pivI prev sp : Int}
    {prowI prowQ : List Int} {rowsI rowsQ : List (List Int)}
    (hprev : prev ≠ 0) (hsp : sp ≠ 0)
    (hprow : prowQ = prowI.map (fun x => sp * x))
    (Hdiv : ∀ (row : List Int) (a b : Int),
      prev ∣ pivI * a - getAtI c row * b)
    (h : RowScaled rowsI rowsQ) :
    RowScaled (elimBelowI c r pivI prev prowI rowsI)
      (elimBelowQ c r (sp * pivI) prowQ rowsQ) := by
  rw [hprow]
  exact elimBelow_rowScaled hprev hsp Hdiv 0 h

end DuoProj
