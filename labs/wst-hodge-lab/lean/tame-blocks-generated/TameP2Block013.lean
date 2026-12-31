import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block013
def trace : Trace 12 := [
  (0, (1645, 0)),
  (1, (2998, 0)),
  (2, (1100, 0)),
  (3, (3272, 0)),
  (4, (3536, 0)),
  (5, (1632, 0)),
  (6, (3264, 0)),
  (7, (2176, 0)),
  (8, (256, 0)),
  (9, (512, 0)),
  (10, (3072, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (1645, 0)),
  (1, (2998, 0)),
  (2, (2455, 0)),
  (3, (1918, 0)),
  (4, (3005, 0)),
  (5, (3542, 0)),
  (6, (3815, 0)),
  (7, (1913, 0)),
  (8, (1657, 0)),
  (9, (2974, 0)),
  (10, (2942, 0)),
  (11, (3479, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block013
