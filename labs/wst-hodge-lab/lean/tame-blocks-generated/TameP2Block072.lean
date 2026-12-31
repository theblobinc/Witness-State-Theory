import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block072
def trace : Trace 20 := [
  (0, (126983, 0)),
  (1, (237582, 0)),
  (2, (65540, 0)),
  (3, (131080, 0)),
  (4, (788336, 0)),
  (5, (528096, 0)),
  (6, (1088, 0)),
  (7, (2176, 0)),
  (8, (15616, 0)),
  (9, (5632, 0)),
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
  (0, (126983, 0)),
  (1, (151561, 0)),
  (2, (217101, 0)),
  (3, (106502, 0)),
  (4, (788336, 0)),
  (5, (528096, 0)),
  (6, (265680, 0)),
  (7, (525920, 0)),
  (8, (314387, 0)),
  (9, (541729, 0)),
  (10, (201548, 0)),
  (11, (144072, 0)),
  (12, (264457, 0)),
  (13, (788231, 0)),
  (14, (525830, 0)),
  (15, (265485, 0)),
  (16, (74017, 0)),
  (17, (201491, 0)),
  (18, (135458, 0)),
  (19, (78609, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block072
