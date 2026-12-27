import HodgePackedBoundRowsEndpoint
import SexticP2ExactMinorAssembly
import ExactMinorAssembly

/-! Concrete two-prime determinant-remainder endpoint: compile only after
both full, source-bound rank AND signed-input assemblies are qualified.
Both primes are kept in different namespaces. This does not identify the
signed entries with geometric cycle pairings. -/
namespace WST.Hodge.SexticBoundMinorEndpoint
open WST.Hodge.PackedBoundRowsEndpoint

theorem determinant_two_remainder :
    (boundMatrix (-4) SexticP2ExactMinorAssembly.rows).det % 2 = 1 := by
  apply exact_list_det_mod_two SexticP2RowTraceData.trace (-4) SexticP2ExactMinorAssembly.rows
  · rw [SexticP2ExactMinorAssembly.packed_eq]
    exact SexticP2RowTraceAssembly.indices
  · rw [SexticP2ExactMinorAssembly.packed_eq]
    exact SexticP2RowTraceAssembly.checked
  · exact SexticP2ExactMinorAssembly.checked

theorem determinant_three_remainder :
    (boundMatrix (-25) ExactMinorAssembly.rows).det % 3 ≠ 0 := by
  apply exact_list_det_mod_three RowTraceData.trace (-25) ExactMinorAssembly.rows
  · rw [ExactMinorAssembly.packed_eq]
    exact RowTraceAssembly.indices
  · rw [ExactMinorAssembly.packed_eq]
    exact RowTraceAssembly.checked
  · exact ExactMinorAssembly.checked

#print axioms determinant_two_remainder
#print axioms determinant_three_remainder
end WST.Hodge.SexticBoundMinorEndpoint
