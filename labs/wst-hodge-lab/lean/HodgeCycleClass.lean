import Std.Tactic
namespace WST.Hodge
-- Finite arithmetic only, not formal algebraic geometry.
-- Chow-to-Betti cycle-class map, finite layer.
--
-- At the finite level the cycle-class data of a census character is
-- its Galois orbit (HodgeDescent), and the class is recorded by a
-- canonical representative: the lexicographically smaller of the
-- character and its negation (the character itself when fixed).
-- This module defines that representative on digit lists and proves
-- the three properties the class bookkeeping uses: the
-- representative is constant on orbits, it is idempotent, and it
-- preserves the digit sum (so it maps the census to itself).
-- The geometric cycle-class map itself (Chow group to Betti
-- cohomology) is the cited literature construction (JHEP 06 (2024)
-- 046, sections 2-3, after Shioda 1979), NOT anything proved here.

/-- Digitwise negation mod 6, as in HodgeDescent. -/
def negTuple (t : List Nat) : List Nat := t.map (fun a => 6 - a)

/-- Lexicographic <= on digit lists. -/
def lexLe : List Nat → List Nat → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => if a < b then true else if a > b then false else lexLe as bs

/-- Canonical representative of a Galois orbit. -/
def canonRep (t : List Nat) : List Nat :=
  if lexLe t (negTuple t) then t else negTuple t

/-- Negation is an involution on tuples of census digits. -/
theorem negTuple_involutive (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) : negTuple (negTuple t) = t := by
  unfold negTuple
  rw [List.map_map]
  have hcomp : (fun a => 6 - (6 - a)) =ᶠ[t] id := by
    intro a ha
    have ha' := h a ha
    simp only [Function.comp_apply, id_eq]
    omega
  rw [List.map_congr hcomp]
  simp

/-- Lex order is total on digit lists. -/
theorem lexLe_total (s t : List Nat) : lexLe s t = true ∨ lexLe t s = true := by
  induction s generalizing t with
  | nil => exact Or.inl rfl
  | cons a as ih =>
    cases t with
    | nil => exact Or.inr rfl
    | cons b bs =>
      by_cases hab : a < b
      · exact Or.inl (by simp [lexLe, hab])
      · by_cases hba : b < a
        · exact Or.inr (by simp [lexLe, hba, Nat.not_lt.mpr (Nat.le_of_lt hba)])
        · have heq : a = b := by omega
          subst heq
          rcases ih bs with h1 | h1
          · exact Or.inl (by simp [lexLe, h1])
          · exact Or.inr (by simp [lexLe, h1])

/-- The representative is constant on the orbit {t, neg t}. -/
theorem canonRep_neg (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) : canonRep (negTuple t) = canonRep t := by
  unfold canonRep
  rw [negTuple_involutive t h]
  rcases lexLe_total t (negTuple t) with h1 | h1
  · rw [if_pos h1]
    by_cases h2 : lexLe (negTuple t) t = true
    · rw [if_pos h2]
    · rw [if_neg (by simp [h2])]
  · rw [if_neg (by simp [h1])]
    rw [if_pos h1]

/-- The representative is idempotent on census tuples. -/
theorem canonRep_idempotent (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) :
    canonRep (canonRep t) = canonRep t := by
  unfold canonRep
  by_cases h1 : lexLe t (negTuple t) = true
  · rw [if_pos h1, if_pos h1]
  · rw [if_neg h1]
    have h2 : lexLe (negTuple t) (negTuple (negTuple t)) = true := by
      rw [negTuple_involutive t h]
      rcases lexLe_total t (negTuple t) with hh | hh
      · exact hh
      · simp [h1] at hh
        exact hh
    rw [if_pos h2]
    exact canonRep_neg t h ▸ rfl

/-- The representative preserves the digit sum, hence maps census
    tuples (sum 18) to census tuples. -/
theorem canonRep_sum (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) (hl : t.length = 6) :
    (canonRep t).sum = t.sum := by
  unfold canonRep
  by_cases h1 : lexLe t (negTuple t) = true
  · rw [if_pos h1]
  · rw [if_neg h1]
    have hsum : (negTuple t).sum = 6 * t.length - t.sum := by
      unfold negTuple
      rw [List.sum_map_sub_nat]
      · simp [List.sum_const, List.length_map]
      · intro a ha
        have ha' := h a ha
        omega
    rw [hsum, hl]

#print axioms negTuple_involutive
#print axioms lexLe_total
#print axioms canonRep_neg
#print axioms canonRep_idempotent
#print axioms canonRep_sum
end WST.Hodge
