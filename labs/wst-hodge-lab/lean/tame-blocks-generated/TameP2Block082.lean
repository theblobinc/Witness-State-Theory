import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block082
def trace : Trace 20 := [
  (0, (215, 0)),
  (1, (190, 0)),
  (2, (60, 0)),
  (3, (40, 0)),
  (4, (789968, 0)),
  (5, (263776, 0)),
  (6, (945472, 0)),
  (7, (505472, 0)),
  (8, (682240, 0)),
  (9, (1031680, 0)),
  (10, (998400, 0)),
  (11, (665600, 0)),
  (12, (372736, 0)),
  (13, (1007616, 0)),
  (14, (376832, 0)),
  (15, (1015808, 0)),
  (16, (983040, 0)),
  (17, (655360, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (215, 0)),
  (1, (105, 0)),
  (2, (235, 0)),
  (3, (125, 0)),
  (4, (789767, 0)),
  (5, (263689, 0)),
  (6, (155792, 0)),
  (7, (241888, 0)),
  (8, (682240, 0)),
  (9, (1031680, 0)),
  (10, (715520, 0)),
  (11, (1015040, 0)),
  (12, (148998, 0)),
  (13, (118029, 0)),
  (14, (377047, 0)),
  (15, (671849, 0)),
  (16, (704747, 0)),
  (17, (999549, 0)),
  (18, (149001, 0)),
  (19, (118023, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block082
