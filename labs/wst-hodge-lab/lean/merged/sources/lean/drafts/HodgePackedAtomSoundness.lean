import HodgePackedBitLaws
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.IntervalCases

/-! Pointwise mathematical semantics of the qualified lightweight packed atom.
No Array checker or Array replay proof is imported. -/
namespace WST.Hodge.PackedAtomSoundness
open WST.Hodge.PackedAtom

def validRow {n : Nat} (p : Nat) (r : Row n) : Prop :=
  ∀ i : Fin n, coeff r i.val < p

def rowValue {n : Nat} (p : Nat) (r : Row n) (i : Fin n) : ZMod p :=
  (coeff r i.val : ZMod p)

def dot {n p : Nat} (r : Row n) (x : Fin n → ZMod p) : ZMod p :=
  ∑ i, rowValue p r i * x i

theorem goodRow_valid {n p : Nat} (hp : p=2 ∨ p=3) (a : Row n)
    (h : goodRow p a = true) : validRow p a := by
  exact WST.Hodge.PackedBitLaws.goodRow_valid hp a h

-- Exact finite-field addition. All the arithmetic is on a single bit,
-- so neither this theorem nor its proof enumerates matrix entries.
theorem plus_semantics {n p : Nat} (hp : p=2 ∨ p=3) (a b : Row n)
    (ha : validRow p a) (hb : validRow p b) (i : Fin n) :
    coeff (plus p a b) i.val < p ∧
    rowValue p (plus p a b) i = rowValue p a i + rowValue p b i := by
  refine ⟨WST.Hodge.PackedBitLaws.plus_valid hp a b ha hb i, ?_⟩
  unfold rowValue
  rw [WST.Hodge.PackedBitLaws.plus_mod hp a b ha hb i]
  simp [ZMod.natCast_mod]

theorem scale_semantics {n p : Nat} (hp : p=2 ∨ p=3)
    (a : Row n) (ha : validRow p a) (c : Nat) (hc : c < p) (i : Fin n) :
    coeff (scale c a) i.val < p ∧
    rowValue p (scale c a) i = (c : ZMod p) * rowValue p a i := by
  refine ⟨WST.Hodge.PackedBitLaws.scale_valid hp a ha c hc i, ?_⟩
  unfold rowValue
  rw [WST.Hodge.PackedBitLaws.scale_mod hp a ha c hc i]
  simp [ZMod.natCast_mod]

theorem dot_plus {n p : Nat} (hp : p=2 ∨ p=3) (a b : Row n)
    (ha : validRow p a) (hb : validRow p b) (x : Fin n → ZMod p) :
    dot (plus p a b) x = dot a x + dot b x := by
  unfold dot
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [(plus_semantics hp a b ha hb i).2,add_mul]

theorem dot_scale {n p : Nat} (hp : p=2 ∨ p=3) (a : Row n)
    (ha : validRow p a) (c : Nat) (hc : c < p) (x : Fin n → ZMod p) :
    dot (scale c a) x = (c : ZMod p) * dot a x := by
  unfold dot
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [(scale_semantics hp a ha c hc i).2,mul_assoc]

theorem pivot_unit {p v : Nat} (hp : p=2 ∨ p=3) (hv : 0<v) (hl : v<p) :
    (v : ZMod p)*(v : ZMod p) = 1 := by
  rcases hp with rfl | rfl <;> interval_cases v <;> decide

#print axioms goodRow_valid
#print axioms plus_semantics
#print axioms scale_semantics
#print axioms dot_plus
#print axioms dot_scale
#print axioms pivot_unit
end WST.Hodge.PackedAtomSoundness
