import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block036
def trace : Trace 20 := [
  (0, (49859, 0)),
  (1, (33154, 0)),
  (2, (343060, 0)),
  (3, (660520, 0)),
  (4, (274640, 0)),
  (5, (528480, 0)),
  (6, (1088, 0)),
  (7, (2176, 0)),
  (8, (768, 0)),
  (9, (512, 0)),
  (10, (15360, 0)),
  (11, (10240, 0)),
  (12, (700416, 0)),
  (13, (352256, 0)),
  (14, (344064, 0)),
  (15, (688128, 0)),
  (16, (196608, 0)),
  (17, (131072, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (49859, 0)),
  (1, (33154, 0)),
  (2, (343060, 0)),
  (3, (660520, 0)),
  (4, (274640, 0)),
  (5, (528480, 0)),
  (6, (100614, 0)),
  (7, (183819, 0)),
  (8, (49603, 0)),
  (9, (33666, 0)),
  (10, (988220, 0)),
  (11, (337940, 0)),
  (12, (135458, 0)),
  (13, (78609, 0)),
  (14, (144162, 0)),
  (15, (201011, 0)),
  (16, (6502, 0)),
  (17, (14301, 0)),
  (18, (9562, 0)),
  (19, (8181, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block036
