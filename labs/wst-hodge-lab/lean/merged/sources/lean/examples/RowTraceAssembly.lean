import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
namespace RowTraceData
def trace : Trace 2 := toy2Trace
end RowTraceData
namespace RowTraceAssembly
def rows : List (Fin 2 × Row 2) := [(0,(3,0)),(1,(1,0))]
theorem checked : rows.all (fun ir => rowCheck 2 RowTraceData.trace ir.1 ir.2) = true := by decide
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 2 => i) := by decide
#print axioms checked
#print axioms indices
end RowTraceAssembly
