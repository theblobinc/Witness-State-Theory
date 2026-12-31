import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block104
def trace : Trace 12 := [
  (0, (2455, 0)),
  (1, (1918, 0)),
  (2, (4092, 0)),
  (3, (2728, 0)),
  (4, (2448, 0)),
  (5, (3808, 0)),
  (6, (3264, 0)),
  (7, (2176, 0)),
  (8, (768, 0)),
  (9, (512, 0)),
  (10, (3072, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (2455, 0)),
  (1, (3817, 0)),
  (2, (1643, 0)),
  (3, (3542, 0)),
  (4, (1913, 0)),
  (5, (2462, 0)),
  (6, (3547, 0)),
  (7, (2998, 0)),
  (8, (3799, 0)),
  (9, (1897, 0)),
  (10, (2941, 0)),
  (11, (3478, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block104
