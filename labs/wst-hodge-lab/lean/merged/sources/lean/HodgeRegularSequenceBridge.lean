import Mathlib.RingTheory.Regular.RegularSequence
import Mathlib.RingTheory.AdjoinRoot

/-! Explicit regular-sequence constructor for three successive quotient
modules, and finite/faithful monic extension steps. The identification
of a geometric coordinate ring with a specified tower and the
Cohen–Macaulay/Proj purity theorem remain separate. -/
namespace WST.Hodge.RegularSequenceBridge

open RingTheory.Sequence Submodule Polynomial
variable {R : Type*} [CommRing R]

theorem triple_regular (a b c : R)
    (ha : IsSMulRegular R a)
    (hb : IsSMulRegular (QuotSMulTop a R) b)
    (hc : IsSMulRegular (QuotSMulTop b (QuotSMulTop a R)) c)
    [Nontrivial (QuotSMulTop c (QuotSMulTop b (QuotSMulTop a R)))] :
    IsRegular R [a,b,c] := by
  rw [isRegular_cons_iff, isRegular_cons_iff, isRegular_cons_iff]
  exact ⟨ha,hb,hc,IsRegular.nil R _⟩

theorem monic_finite (f : Polynomial R) (hf : f.Monic) :
    Module.Finite R (AdjoinRoot f) :=
  Module.Finite.of_basis (AdjoinRoot.powerBasisAux' hf)

theorem monic_faithful (f : Polynomial R) (hf : f.Monic) (hd : 0 < f.degree) :
    FaithfulSMul R (AdjoinRoot f) :=
  AdjoinRoot.faithfulSMul_of_monic_of_degree_pos hf hd

#print axioms triple_regular
#print axioms monic_finite
#print axioms monic_faithful
end WST.Hodge.RegularSequenceBridge
