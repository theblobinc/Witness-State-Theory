import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block121
def trace : Trace 20 := [
  (0, (192523, 0)),
  (1, (106502, 0)),
  (2, (196620, 0)),
  (3, (131080, 0)),
  (4, (265680, 0)),
  (5, (525920, 0)),
  (6, (1088, 0)),
  (7, (2176, 0)),
  (8, (15616, 0)),
  (9, (5632, 0)),
  (10, (5120, 0)),
  (11, (10240, 0)),
  (12, (634880, 0)),
  (13, (483328, 0)),
  (14, (1032192, 0)),
  (15, (688128, 0)),
  (16, (983040, 0)),
  (17, (655360, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (192523, 0)),
  (1, (217101, 0)),
  (2, (126983, 0)),
  (3, (151561, 0)),
  (4, (265680, 0)),
  (5, (525920, 0)),
  (6, (264592, 0)),
  (7, (528096, 0)),
  (8, (78276, 0)),
  (9, (135752, 0)),
  (10, (74116, 0)),
  (11, (144072, 0)),
  (12, (525830, 0)),
  (13, (265485, 0)),
  (14, (151696, 0)),
  (15, (237792, 0)),
  (16, (135698, 0)),
  (17, (78129, 0)),
  (18, (135458, 0)),
  (19, (78609, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block121
