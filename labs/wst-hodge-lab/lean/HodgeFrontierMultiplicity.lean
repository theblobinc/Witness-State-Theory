import Std.Tactic

namespace WST.Hodge.Frontier

/-! The multiplicities a,b,c,d,e are for the NONZERO representatives
    1,2,3,4,5 of Z/6. These are finite arithmetic statements. They do
    not assert that any Hodge class is algebraic. -/

/-- Complementary pairs occur at residues (1,5), (2,4), or (3,3). -/
def HasPair (a b c d e : Nat) : Prop :=
  (0 < a ∧ 0 < e) ∨ (0 < b ∧ 0 < d) ∨ 2 ≤ c

/-- A zero-sum triple has sum 6 or 12 for representatives 1 through 5. -/
def HasZeroSumTriple (a b c d e : Nat) : Prop :=
  (2 ≤ a ∧ 0 < d) ∨ (0 < a ∧ 0 < b ∧ 0 < c) ∨
  3 ≤ b ∨ (0 < b ∧ 2 ≤ e) ∨ (0 < c ∧ 0 < d ∧ 0 < e) ∨ 3 ≤ d

/-- F1: matched nonzero complementary multiplicities force a pair. -/
theorem pairedMultiplicity_hasPair (a b c d e : Nat)
    (hlen : a + b + c + d + e = 6)
    (h15 : a = e) (h24 : b = d) : HasPair a b c d e := by
  unfold HasPair
  omega

/-- Absence of a complementary pair constrains the multiplicities. -/
theorem noPair_constraints (a b c d e : Nat)
    (h : ¬ HasPair a b c d e) :
    (a = 0 ∨ e = 0) ∧ (b = 0 ∨ d = 0) ∧ c ≤ 1 := by
  unfold HasPair at h
  omega

/-- F2: length and middle degree, together with absence of pairs,
    force exactly the two known unpaired multiplicity vectors.

    For sextic Hodge-admissible characters the sum is 18. This theorem
    requires only that sum and the length, not a cohomology comparison. -/
theorem unpairedMultiplicity_classify (a b c d e : Nat)
    (hlen : a + b + c + d + e = 6)
    (hwt : a + 2*b + 3*c + 4*d + 5*e = 18)
    (hpair : ¬ HasPair a b c d e) :
    (a = 2 ∧ b = 0 ∧ c = 0 ∧ d = 4 ∧ e = 0) ∨
    (a = 0 ∧ b = 4 ∧ c = 0 ∧ d = 0 ∧ e = 2) := by
  obtain ⟨h15, h24, hc⟩ := noPair_constraints a b c d e hpair
  rcases h15 with ha | he <;> rcases h24 with hb | hd <;> omega

/-- In the two unpaired shapes a triple of 2s or 4s is present. -/
theorem unpairedMultiplicity_hasZeroSumTriple (a b c d e : Nat)
    (hlen : a + b + c + d + e = 6)
    (hwt : a + 2*b + 3*c + 4*d + 5*e = 18)
    (hpair : ¬ HasPair a b c d e) : HasZeroSumTriple a b c d e := by
  have h := unpairedMultiplicity_classify a b c d e hlen hwt hpair
  unfold HasZeroSumTriple
  omega

/-- Both vectors actually occur in the finite multiplicity domain. -/
theorem unpairedShapeOne :
    2 + 0 + 0 + 4 + 0 = (6 : Nat) ∧
    2 + 2*0 + 3*0 + 4*4 + 5*0 = (18 : Nat) ∧
    ¬ HasPair 2 0 0 4 0  := by
  unfold HasPair
  decide

theorem unpairedShapeTwo :
    0 + 4 + 0 + 0 + 2 = (6 : Nat) ∧
    0 + 2*4 + 3*0 + 4*0 + 5*2 = (18 : Nat) ∧
    ¬ HasPair 0 4 0 0 2  := by
  unfold HasPair
  decide

#print axioms pairedMultiplicity_hasPair
#print axioms noPair_constraints
#print axioms unpairedMultiplicity_classify
#print axioms unpairedMultiplicity_hasZeroSumTriple
#print axioms unpairedShapeOne
#print axioms unpairedShapeTwo
end WST.Hodge.Frontier
