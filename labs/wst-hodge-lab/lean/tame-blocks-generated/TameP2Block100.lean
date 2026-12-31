import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block100
def trace : Trace 12 := [
  (0, (2519, 0)),
  (1, (1982, 0)),
  (2, (3900, 0)),
  (3, (2600, 0)),
  (4, (2864, 0)),
  (5, (1568, 0)),
  (6, (192, 0)),
  (7, (128, 0)),
  (8, (2304, 0)),
  (9, (3584, 0)),
  (10, (3072, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (2519, 0)),
  (1, (3689, 0)),
  (2, (1771, 0)),
  (3, (2941, 0)),
  (4, (3547, 0)),
  (5, (1645, 0)),
  (6, (3005, 0)),
  (7, (3542, 0)),
  (8, (1897, 0)),
  (9, (2494, 0)),
  (10, (3563, 0)),
  (11, (1661, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block100
