import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block084
def trace : Trace 20 := [
  (0, (235, 0)),
  (1, (150, 0)),
  (2, (20, 0)),
  (3, (40, 0)),
  (4, (209360, 0)),
  (5, (70240, 0)),
  (6, (751936, 0)),
  (7, (892544, 0)),
  (8, (1015040, 0)),
  (9, (366080, 0)),
  (10, (998400, 0)),
  (11, (665600, 0)),
  (12, (700416, 0)),
  (13, (352256, 0)),
  (14, (704512, 0)),
  (15, (360448, 0)),
  (16, (983040, 0)),
  (17, (655360, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (235, 0)),
  (1, (125, 0)),
  (2, (105, 0)),
  (3, (190, 0)),
  (4, (209171, 0)),
  (5, (70177, 0)),
  (6, (542852, 0)),
  (7, (822472, 0)),
  (8, (1015040, 0)),
  (9, (366080, 0)),
  (10, (382720, 0)),
  (11, (682240, 0)),
  (12, (545298, 0)),
  (13, (323889, 0)),
  (14, (704747, 0)),
  (15, (999549, 0)),
  (16, (377047, 0)),
  (17, (671849, 0)),
  (18, (545313, 0)),
  (19, (323859, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block084
