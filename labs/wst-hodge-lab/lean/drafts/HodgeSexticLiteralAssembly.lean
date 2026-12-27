import SexticP2ExactMinorAssembly
import ExactMinorAssembly
import HodgePackedIntegerEndpoint

/-! Combined concrete two-prime arithmetic endpoint. Modulo 2 is renamed
to avoid collision with the retained modulo-3 generated modules. The
namespaced rank and exact assemblies must actually compile; this module
does not establish the geometric evaluation or Fourier-annihilator premise. -/
namespace WST.Hodge.SexticLiteralAssembly
open WST.Hodge.PackedAtom WST.Hodge.PackedExactRows
open WST.Hodge.PackedListAssembly WST.Hodge.PackedZModBridge
open WST.Hodge.PackedIntegerEndpoint WST.Hodge.DeterminantAnnihilator

abbrev I := Fin 1752

def M2 : Matrix I I ℤ :=
  Matrix.of (exactMatrix (-4) SexticP2ExactMinorAssembly.rows)

def M3 : Matrix I I ℤ :=
  Matrix.of (exactMatrix (-25) ExactMinorAssembly.rows)

theorem input2 (i j : I) :
    (M2 i j : ZMod 2) = decoded (familyFromRows SexticP2RowTraceAssembly.rows) i j :=
  integer_input_cast_of_remainders M2 _
    (fun i j => SexticP2ExactMinorAssembly.entries i j) i j

theorem input3 (i j : I) :
    (M3 i j : ZMod 3) = decoded (familyFromRows RowTraceAssembly.rows) i j :=
  integer_input_cast_of_remainders M3 _
    (fun i j => ExactMinorAssembly.entries i j) i j

theorem sextic_arithmetic_close {A : Type*} [AddCommGroup A]
    (L : AddSubgroup A)
    (B2 B3 : (I → ℤ) →+ A) (e2 e3 : A →+ (I → ℤ))
    (he2 : Function.Injective e2) (he3 : Function.Injective e3)
    (hB2 : ∀ c, B2 c ∈ L) (hB3 : ∀ c, B3 c ∈ L)
    (eval2 : ∀ c, e2 (B2 c) = M2.transpose.mulVec c)
    (eval3 : ∀ c, e3 (B3 c) = M3.transpose.mulVec c)
    (kill : Annihilates L 20155392) : L = ⊤ :=
  close_from_checked_minors L M2 M3 B2 B3 e2 e3 he2 he3 hB2 hB3 eval2 eval3
    (familyFromRows SexticP2RowTraceAssembly.rows)
    (familyFromRows RowTraceAssembly.rows)
    SexticP2RowTraceData.trace RowTraceData.trace
    (checked_family _ _ SexticP2RowTraceAssembly.indices SexticP2RowTraceAssembly.checked)
    (checked_family _ _ RowTraceAssembly.indices RowTraceAssembly.checked)
    input2 input3 kill

#print axioms input2
#print axioms input3
#print axioms sextic_arithmetic_close
end WST.Hodge.SexticLiteralAssembly
