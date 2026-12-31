import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block075
def trace : Trace 20 := [
  (0, (576547, 0)),
  (1, (296978, 0)),
  (2, (205708, 0)),
  (3, (135752, 0)),
  (4, (262160, 0)),
  (5, (524320, 0)),
  (6, (12480, 0)),
  (7, (8320, 0)),
  (8, (5888, 0)),
  (9, (15872, 0)),
  (10, (15360, 0)),
  (11, (10240, 0)),
  (12, (774144, 0)),
  (13, (876544, 0)),
  (14, (344064, 0)),
  (15, (688128, 0)),
  (16, (327680, 0)),
  (17, (655360, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (576547, 0)),
  (1, (803889, 0)),
  (2, (205708, 0)),
  (3, (135752, 0)),
  (4, (541729, 0)),
  (5, (821298, 0)),
  (6, (201548, 0)),
  (7, (144072, 0)),
  (8, (999549, 0)),
  (9, (704747, 0)),
  (10, (11008, 0)),
  (11, (5632, 0)),
  (12, (205603, 0)),
  (13, (78129, 0)),
  (14, (143922, 0)),
  (15, (201491, 0)),
  (16, (11243, 0)),
  (17, (15741, 0)),
  (18, (9562, 0)),
  (19, (8181, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block075
