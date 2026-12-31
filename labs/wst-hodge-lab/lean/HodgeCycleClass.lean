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

/-- Negation is an involution on tuples of census digits.
    STAGING REPAIR v2 (proof script only, statement unchanged): the
    draft's `List.map_congr` / `=ᶠ[t]` step names constants that do not
    exist in the pinned Mathlib (the notation itself fails to parse);
    replaced by a direct induction. -/
theorem negTuple_involutive (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) : negTuple (negTuple t) = t := by
  induction t with
  | nil => rfl
  | cons a as ih =>
    have ha : 1 ≤ a ∧ a ≤ 5 := h a (by simp)
    have ih' := ih (fun b hb => h b (List.mem_cons_of_mem a hb))
    show (6 - (6 - a)) :: negTuple (negTuple as) = a :: as
    rw [ih']
    congr 1
    omega

/-- STAGING HELPER (new lemma; no recorded statement changed):
    antisymmetry of the digit-list lex order. The draft's
    `canonRep_neg` proof leaves its both-ways case unsolved; it needs
    exactly this. -/
theorem lexLe_antisymm {s t : List Nat}
    (h1 : lexLe s t = true) (h2 : lexLe t s = true) : s = t := by
  induction s generalizing t with
  | nil =>
    cases t with
    | nil => rfl
    | cons b bs => simp [lexLe] at h2
  | cons a as ih =>
    cases t with
    | nil => simp [lexLe] at h1
    | cons b bs =>
      have hab : a = b := by
        rcases Nat.lt_trichotomy a b with hlt | heq | hgt
        · exfalso
          have hnba : ¬ (b < a) := by omega
          have hfal : lexLe (b :: bs) (a :: as) = false := by
            simp [lexLe, hnba, hlt]
          rw [hfal] at h2
          simp at h2
        · exact heq
        · exfalso
          have hnlt : ¬ (a < b) := by omega
          have hfal : lexLe (a :: as) (b :: bs) = false := by
            simp [lexLe, hgt, hnlt]
          rw [hfal] at h1
          simp at h1
      subst hab
      have h1' : lexLe as bs = true := by simpa [lexLe] using h1
      have h2' : lexLe bs as = true := by simpa [lexLe] using h2
      rw [ih h1' h2']

/-- STAGING HELPER (new lemma; no recorded statement changed): the sum
    of the negated tuple, by induction, in addition form (no truncated
    subtraction). The draft's `canonRep_sum` proof used
    `List.sum_map_sub_nat`, which does not exist in the pinned
    Mathlib. -/
theorem negTuple_sum_add (t : List Nat) (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) :
    (negTuple t).sum + t.sum = 6 * t.length := by
  induction t with
  | nil => rfl
  | cons a as ih =>
    have ha : 1 ≤ a ∧ a ≤ 5 := h a (by simp)
    have ih' := ih (fun b hb => h b (List.mem_cons_of_mem a hb))
    show ((6 - a) + (negTuple as).sum) + (a + as.sum) = 6 * (as.length + 1)
    omega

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

/-- The representative is constant on the orbit {t, neg t}.
    STAGING REPAIR v2 (proof script only, statement unchanged): the
    draft's case split leaves the both-ways-lexLe case with the
    unsolved goal `negTuple t = t`; closed here via lexLe_antisymm. -/
theorem canonRep_neg (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) : canonRep (negTuple t) = canonRep t := by
  unfold canonRep
  rw [negTuple_involutive t h]
  by_cases h1 : lexLe t (negTuple t) = true
  · rw [if_pos h1]
    by_cases h2 : lexLe (negTuple t) t = true
    · rw [if_pos h2]
      exact (lexLe_antisymm h1 h2).symm
    · rw [if_neg h2]
  · rw [if_neg h1]
    have h2 : lexLe (negTuple t) t = true := by
      rcases lexLe_total t (negTuple t) with hh | hh
      · exact absurd hh h1
      · exact hh
    rw [if_pos h2]

/-- The representative is idempotent on census tuples.
    STAGING REPAIR v2 (proof script only, statement unchanged):
    case split on the defining if, using canonRep_neg. -/
theorem canonRep_idempotent (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) :
    canonRep (canonRep t) = canonRep t := by
  by_cases h1 : lexLe t (negTuple t) = true
  · have ht : canonRep t = t := by
      unfold canonRep
      rw [if_pos h1]
    rw [ht]
    exact ht
  · have ht : canonRep t = negTuple t := by
      unfold canonRep
      rw [if_neg h1]
    rw [ht, canonRep_neg t h]
    exact ht

/-- The representative preserves the digit sum, hence maps census
    tuples (sum 18) to census tuples. -/
theorem canonRep_sum (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) (hl : t.length = 6) (hs : t.sum = 18) :
    (canonRep t).sum = t.sum := by
  unfold canonRep
  by_cases h1 : lexLe t (negTuple t) = true
  · rw [if_pos h1]
  · rw [if_neg h1]
    have hsum : (negTuple t).sum = 6 * t.length - t.sum := by
      have hadd := negTuple_sum_add t h
      omega
    rw [hsum, hl]
    omega

-- COUNTEREXAMPLE RECORD (kept as regression evidence): the original
-- canonRep_sum statement (no t.sum = 18 hypothesis) was FALSE; these
-- evals are the deciding evidence: canonRep [4,1,1,1,1,1] =
-- [2,5,5,5,5,5], sum 27 /= 9. The statement was corrected on
-- Dec 31, 2026 by adding the census hypothesis (hs : t.sum = 18),
-- per Hugh's adopted decision (work_id
-- hodge-cycleclass-canonrep-fix-20261231).
#eval canonRep [4, 1, 1, 1, 1, 1]
#eval (canonRep [4, 1, 1, 1, 1, 1]).sum
#eval ([4, 1, 1, 1, 1, 1] : List Nat).sum

#print axioms negTuple_involutive
#print axioms lexLe_total
#print axioms canonRep_neg
#print axioms canonRep_idempotent
#print axioms canonRep_sum
end WST.Hodge
