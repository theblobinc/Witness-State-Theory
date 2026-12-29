import Mathlib

/-!
# Kalmár prime-grid boundary candidate

This file formalizes the proposed closed-form boundary coefficient and its
basic exact values.  It does not claim that the existing univariate `eval`
recurrence has been shown to equal this candidate; that bridge is the open
prime-grid theorem.
-/

namespace WST.Hodge.KalmarPrimeGrid

/-- The one-variable boundary coefficient: 1 at zero, 1-p otherwise. -/
def boundaryFactor (p : ℕ) (i : ℕ) : ℤ :=
  if i = 0 then 1 else 1 - (p : ℤ)

/-- The proposed bivariate boundary value on the `(p,q)` prime grid. -/
def boundaryCandidate (p q i j : ℕ) : ℤ :=
  boundaryFactor p i * boundaryFactor q j

@[simp] theorem boundaryFactor_zero (p : ℕ) :
    boundaryFactor p 0 = 1 := by
  simp [boundaryFactor]

@[simp] theorem boundaryFactor_succ (p i : ℕ) :
    boundaryFactor p (i + 1) = 1 - (p : ℤ) := by
  simp [boundaryFactor]

theorem boundaryFactor_of_pos (p i : ℕ) (hi : 0 < i) :
    boundaryFactor p i = 1 - (p : ℤ) := by
  simp [boundaryFactor, Nat.ne_of_gt hi]

@[simp] theorem boundaryCandidate_zero_zero (p q : ℕ) :
    boundaryCandidate p q 0 0 = 1 := by
  simp [boundaryCandidate]

theorem boundaryCandidate_pos_zero (p q i : ℕ) (hi : 0 < i) :
    boundaryCandidate p q i 0 = 1 - (p : ℤ) := by
  simp [boundaryCandidate, boundaryFactor_of_pos p i hi]

theorem boundaryCandidate_zero_pos (p q j : ℕ) (hj : 0 < j) :
    boundaryCandidate p q 0 j = 1 - (q : ℤ) := by
  simp [boundaryCandidate, boundaryFactor_of_pos q j hj]

theorem boundaryCandidate_pos_pos (p q i j : ℕ)
    (hi : 0 < i) (hj : 0 < j) :
    boundaryCandidate p q i j =
      (1 - (p : ℤ)) * (1 - (q : ℤ)) := by
  simp [boundaryCandidate, boundaryFactor_of_pos p i hi,
    boundaryFactor_of_pos q j hj]

/-- Generic target predicate. Instantiate `K` with
`fun n => WST.Hodge.KalmarTwist.eval (-1) n` after importing the recurrence module. -/
def primeGridTarget (K : ℕ → ℤ) (p q i j : ℕ) : Prop :=
  K (p ^ i * q ^ j) = boundaryCandidate p q i j

/-- The target written in the explicit form used in the research goal. -/
theorem primeGridTarget_iff_explicit (K : ℕ → ℤ) (p q i j : ℕ) :
    primeGridTarget K p q i j ↔
      K (p ^ i * q ^ j) =
        (if i = 0 then (1 : ℤ) else 1 - (p : ℤ)) *
        (if j = 0 then (1 : ℤ) else 1 - (q : ℤ)) := by
  rfl

end WST.Hodge.KalmarPrimeGrid
