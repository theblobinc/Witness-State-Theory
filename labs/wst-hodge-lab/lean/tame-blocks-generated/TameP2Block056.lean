import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block056
def trace : Trace 12 := [
  (0, (1901, 0)),
  (1, (2486, 0)),
  (2, (844, 0)),
  (3, (712, 0)),
  (4, (208, 0)),
  (5, (96, 0)),
  (6, (192, 0)),
  (7, (128, 0)),
  (8, (256, 0)),
  (9, (512, 0)),
  (10, (1024, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (1901, 0)),
  (1, (2486, 0)),
  (2, (3479, 0)),
  (3, (1769, 0)),
  (4, (1981, 0)),
  (5, (2518, 0)),
  (6, (3559, 0)),
  (7, (2974, 0)),
  (8, (1897, 0)),
  (9, (2494, 0)),
  (10, (2519, 0)),
  (11, (3689, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block056
