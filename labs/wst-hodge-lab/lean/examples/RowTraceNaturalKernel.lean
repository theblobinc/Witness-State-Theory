import RowTraceAssembly
import HodgePackedListKernel
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedListAssembly WST.Hodge.PackedTraceModularSound
open WST.Hodge.PackedListKernel
namespace RowTraceNaturalKernel
theorem zero_kernel :
    ∀ x, Solves 2 (familyFromRows RowTraceAssembly.rows) x ↔
      ∀ i : Fin 2, x i.val % 2 = 0 :=
  checked_list_zero_kernel (by decide : 2=2 ∨ 2=3)
    RowTraceData.trace RowTraceAssembly.rows RowTraceAssembly.indices RowTraceAssembly.checked
#print axioms zero_kernel
end RowTraceNaturalKernel
