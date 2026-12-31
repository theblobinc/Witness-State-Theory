import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block107
def trace : Trace 20 := [
  (0, (49859, 0)),
  (1, (33154, 0)),
  (2, (988220, 0)),
  (3, (670760, 0)),
  (4, (790640, 0)),
  (5, (536800, 0)),
  (6, (12480, 0)),
  (7, (8320, 0)),
  (8, (768, 0)),
  (9, (512, 0)),
  (10, (15360, 0)),
  (11, (10240, 0)),
  (12, (692224, 0)),
  (13, (1040384, 0)),
  (14, (1032192, 0)),
  (15, (688128, 0)),
  (16, (65536, 0)),
  (17, (131072, 0)),
  (18, (262144, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (49859, 0)),
  (1, (33154, 0)),
  (2, (988220, 0)),
  (3, (670760, 0)),
  (4, (790640, 0)),
  (5, (536800, 0)),
  (6, (794800, 0)),
  (7, (528480, 0)),
  (8, (49603, 0)),
  (9, (16961, 0)),
  (10, (993340, 0)),
  (11, (660520, 0)),
  (12, (144162, 0)),
  (13, (201011, 0)),
  (14, (558216, 0)),
  (15, (837836, 0)),
  (16, (15342, 0)),
  (17, (7543, 0)),
  (18, (12282, 0)),
  (19, (13663, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block107
