import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block055
def trace : Trace 20 := [
  (0, (192523, 0)),
  (1, (106502, 0)),
  (2, (65540, 0)),
  (3, (131080, 0)),
  (4, (789424, 0)),
  (5, (525920, 0)),
  (6, (3264, 0)),
  (7, (2176, 0)),
  (8, (5888, 0)),
  (9, (15872, 0)),
  (10, (15360, 0)),
  (11, (10240, 0)),
  (12, (970752, 0)),
  (13, (483328, 0)),
  (14, (344064, 0)),
  (15, (688128, 0)),
  (16, (983040, 0)),
  (17, (655360, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (192523, 0)),
  (1, (106502, 0)),
  (2, (151561, 0)),
  (3, (237582, 0)),
  (4, (789424, 0)),
  (5, (265680, 0)),
  (6, (788336, 0)),
  (7, (528096, 0)),
  (8, (5888, 0)),
  (9, (10496, 0)),
  (10, (11008, 0)),
  (11, (15616, 0)),
  (12, (789259, 0)),
  (13, (265485, 0)),
  (14, (527886, 0)),
  (15, (788231, 0)),
  (16, (10601, 0)),
  (17, (6103, 0)),
  (18, (9881, 0)),
  (19, (7543, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block055
