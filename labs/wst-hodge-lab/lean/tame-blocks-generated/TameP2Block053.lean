import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block053
def trace : Trace 6 := [
  (0, (3, 0)),
  (1, (2, 0)),
  (2, (60, 0)),
  (3, (40, 0)),
  (4, (48, 0)),
  (5, (32, 0))
]
def rows : List (Fin 6 × Row 6) := [
  (0, (3, 0)),
  (1, (2, 0)),
  (2, (60, 0)),
  (3, (20, 0)),
  (4, (51, 0)),
  (5, (17, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 6 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block053
