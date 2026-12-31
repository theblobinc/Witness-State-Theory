import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block010
def trace : Trace 12 := [
  (0, (1769, 0)),
  (1, (2942, 0)),
  (2, (1020, 0)),
  (3, (680, 0)),
  (4, (112, 0)),
  (5, (224, 0)),
  (6, (192, 0)),
  (7, (128, 0)),
  (8, (768, 0)),
  (9, (512, 0)),
  (10, (3072, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (1769, 0)),
  (1, (2942, 0)),
  (2, (3691, 0)),
  (3, (1981, 0)),
  (4, (3559, 0)),
  (5, (2974, 0)),
  (6, (3803, 0)),
  (7, (1901, 0)),
  (8, (3563, 0)),
  (9, (2966, 0)),
  (10, (1982, 0)),
  (11, (3689, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block010
