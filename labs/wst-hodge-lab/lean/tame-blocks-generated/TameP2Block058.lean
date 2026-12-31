import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block058
def trace : Trace 12 := [
  (0, (1657, 0)),
  (1, (2974, 0)),
  (2, (452, 0)),
  (3, (584, 0)),
  (4, (112, 0)),
  (5, (224, 0)),
  (6, (192, 0)),
  (7, (128, 0)),
  (8, (256, 0)),
  (9, (512, 0)),
  (10, (1024, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (1657, 0)),
  (1, (2974, 0)),
  (2, (1981, 0)),
  (3, (2518, 0)),
  (4, (3479, 0)),
  (5, (1769, 0)),
  (6, (3803, 0)),
  (7, (2486, 0)),
  (8, (1645, 0)),
  (9, (2998, 0)),
  (10, (2455, 0)),
  (11, (3817, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block058
