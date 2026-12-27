import HodgePackedAtom
import Lean

/-! Uniform bit-level arithmetic for the actual packed atom, independent
of Mathlib and of the size of the matrix. -/
namespace WST.Hodge.PackedBitLaws
open WST.Hodge.PackedAtom

def Valid {n : Nat} (p : Nat) (r : Row n) := ∀ i : Fin n, coeff r i.val < p

theorem goodRow_valid {n p : Nat} (hp : p=2 ∨ p=3) (a : Row n)
    (h : goodRow p a = true) : Valid p a := by
  intro i
  rcases hp with rfl | rfl
  · have h₂ : a.2 = 0 := by simpa [goodRow] using h
    simp only [coeff,h₂]
    cases ha : a.1.getLsbD i.val <;> simp [ha]
  · have hz : a.1 &&& a.2 = 0 := by simpa [goodRow] using h
    have hb := congrArg (fun b : BitVec n => b.getLsbD i.val) hz
    simp at hb
    unfold coeff
    cases h1 : a.1.getLsbD i.val <;> cases h2 : a.2.getLsbD i.val <;>
      simp_all

theorem plus_mod {n p : Nat} (hp : p=2 ∨ p=3) (a b : Row n)
    (ha : Valid p a) (hb : Valid p b) (i : Fin n) :
    coeff (plus p a b) i.val = (coeff a i.val + coeff b i.val) % p := by
  have h₁ := ha i
  have h₂ := hb i
  rcases hp with rfl | rfl <;>
    simp only [coeff] at h₁ h₂ <;>
    cases aa : a.1.getLsbD i.val <;>
    cases ab : a.2.getLsbD i.val <;>
    cases ba : b.1.getLsbD i.val <;>
    cases bb : b.2.getLsbD i.val <;>
    simp_all [coeff,plus,i.isLt] <;> decide

theorem scale_mod {n p : Nat} (hp : p=2 ∨ p=3)
    (a : Row n) (ha : Valid p a) (c : Nat) (hc : c < p) (i : Fin n) :
    coeff (scale c a) i.val = (c * coeff a i.val) % p := by
  have h₁ := ha i
  have casesC : c=0 ∨ c=1 ∨ c=2 := by omega
  rcases casesC with rfl | rfl | rfl <;>
    rcases hp with rfl | rfl <;>
    simp only [coeff] at h₁ <;>
    cases aa : a.1.getLsbD i.val <;>
    cases ab : a.2.getLsbD i.val <;>
    simp_all [coeff,scale] <;> decide

theorem plus_valid {n p : Nat} (hp : p=2 ∨ p=3) (a b : Row n)
    (ha : Valid p a) (hb : Valid p b) : Valid p (plus p a b) := by
  intro i
  rw [plus_mod hp a b ha hb i]
  exact Nat.mod_lt _ (by omega)

theorem scale_valid {n p : Nat} (hp : p=2 ∨ p=3) (a : Row n)
    (ha : Valid p a) (c : Nat) (hc : c<p) : Valid p (scale c a) := by
  intro i
  rw [scale_mod hp a ha c hc i]
  exact Nat.mod_lt _ (by omega)

#print axioms goodRow_valid
#print axioms plus_mod
#print axioms scale_mod
#print axioms plus_valid
#print axioms scale_valid
end WST.Hodge.PackedBitLaws
