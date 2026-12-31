import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block097
def trace : Trace 12 := [
  (0, (3547, 0)),
  (1, (2998, 0)),
  (2, (2180, 0)),
  (3, (3272, 0)),
  (4, (2992, 0)),
  (5, (1632, 0)),
  (6, (1088, 0)),
  (7, (2176, 0)),
  (8, (768, 0)),
  (9, (512, 0)),
  (10, (3072, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (3547, 0)),
  (1, (1645, 0)),
  (2, (3817, 0)),
  (3, (1918, 0)),
  (4, (1643, 0)),
  (5, (3005, 0)),
  (6, (1913, 0)),
  (7, (2462, 0)),
  (8, (3803, 0)),
  (9, (1901, 0)),
  (10, (1981, 0)),
  (11, (3691, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block097
