/- Finite semantic interval lemmas. Candidate Mathlib source; compile in a
   pinned Mathlib project. This is not a formalization of analytic leaves. -/
import Mathlib.Tactic

namespace WitnessComposition

structure Interval where
  lo : ℚ
  hi : ℚ

def Contains (I : Interval) (x : ℚ) : Prop := I.lo ≤ x ∧ x ≤ I.hi

def add (I J : Interval) : Interval := ⟨I.lo + J.lo, I.hi + J.hi⟩

theorem add_sound {I J : Interval} {x y : ℚ}
    (hx : Contains I x) (hy : Contains J y) : Contains (add I J) (x + y) := by
  exact ⟨add_le_add hx.1 hy.1, add_le_add hx.2 hy.2⟩

def mulPositive (I J : Interval) : Interval := ⟨I.lo * J.lo, I.hi * J.hi⟩

theorem mul_positive_sound {I J : Interval} {x y : ℚ}
    (hI : 0 ≤ I.lo) (hJ : 0 ≤ J.lo)
    (hx : Contains I x) (hy : Contains J y) :
    Contains (mulPositive I J) (x * y) := by
  exact ⟨mul_le_mul hx.1 hy.1 hJ (le_trans hI hx.1),
    mul_le_mul hx.2 hy.2 (le_trans hJ hy.1) (le_trans hI (le_trans hx.1 hx.2))⟩

def intersect (I J : Interval) : Interval := ⟨max I.lo J.lo, min I.hi J.hi⟩

theorem intersect_sound {I J : Interval} {x : ℚ}
    (hx : Contains I x) (hy : Contains J x) : Contains (intersect I J) x := by
  exact ⟨max_le hx.1 hy.1, le_min hx.2 hy.2⟩

/-- Contradiction of a proposed upper bound. -/
theorem excludes_upper {I : Interval} {x b : ℚ}
    (hx : Contains I x) (h : b < I.lo) : ¬ x ≤ b := by
  intro hb
  exact (not_lt_of_ge (le_trans hx.1 hb)) h

end WitnessComposition
#print axioms WitnessComposition.add_sound
#print axioms WitnessComposition.mul_positive_sound
#print axioms WitnessComposition.intersect_sound
#print axioms WitnessComposition.excludes_upper
