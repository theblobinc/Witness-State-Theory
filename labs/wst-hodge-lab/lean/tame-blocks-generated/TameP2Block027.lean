import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block027
def trace : Trace 20 := [
  (0, (151561, 0)),
  (1, (237582, 0)),
  (2, (65540, 0)),
  (3, (131080, 0)),
  (4, (264592, 0)),
  (5, (528096, 0)),
  (6, (3264, 0)),
  (7, (2176, 0)),
  (8, (10496, 0)),
  (9, (15872, 0)),
  (10, (15360, 0)),
  (11, (10240, 0)),
  (12, (421888, 0)),
  (13, (909312, 0)),
  (14, (1032192, 0)),
  (15, (688128, 0)),
  (16, (983040, 0)),
  (17, (655360, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (151561, 0)),
  (1, (237582, 0)),
  (2, (217101, 0)),
  (3, (106502, 0)),
  (4, (264592, 0)),
  (5, (528096, 0)),
  (6, (789424, 0)),
  (7, (525920, 0)),
  (8, (74116, 0)),
  (9, (144072, 0)),
  (10, (205708, 0)),
  (11, (135752, 0)),
  (12, (264457, 0)),
  (13, (527886, 0)),
  (14, (525830, 0)),
  (15, (789259, 0)),
  (16, (74017, 0)),
  (17, (143922, 0)),
  (18, (74257, 0)),
  (19, (144162, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block027
