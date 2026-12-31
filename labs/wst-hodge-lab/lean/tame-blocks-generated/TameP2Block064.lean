import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block064
def trace : Trace 12 := [
  (0, (1897, 0)),
  (1, (2494, 0)),
  (2, (2108, 0)),
  (3, (1064, 0)),
  (4, (48, 0)),
  (5, (32, 0)),
  (6, (192, 0)),
  (7, (128, 0)),
  (8, (1792, 0)),
  (9, (3584, 0)),
  (10, (3072, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (1897, 0)),
  (1, (2494, 0)),
  (2, (1771, 0)),
  (3, (3478, 0)),
  (4, (3815, 0)),
  (5, (2462, 0)),
  (6, (3005, 0)),
  (7, (3542, 0)),
  (8, (2519, 0)),
  (9, (1982, 0)),
  (10, (3563, 0)),
  (11, (1661, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block064
