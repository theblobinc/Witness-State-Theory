import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block000
def trace : Trace 1 := [
  (0, (1, 0))
]
def rows : List (Fin 1 × Row 1) := [
  (0, (1, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 1 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block000
