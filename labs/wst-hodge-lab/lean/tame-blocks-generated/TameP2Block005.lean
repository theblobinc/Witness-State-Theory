import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block005
def trace : Trace 4 := [
  (0, (9, 0)),
  (1, (14, 0)),
  (2, (12, 0)),
  (3, (8, 0))
]
def rows : List (Fin 4 × Row 4) := [
  (0, (9, 0)),
  (1, (14, 0)),
  (2, (11, 0)),
  (3, (13, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 4 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block005
