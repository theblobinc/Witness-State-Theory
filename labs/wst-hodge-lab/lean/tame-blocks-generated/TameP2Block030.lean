import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block030
def trace : Trace 20 := [
  (0, (314387, 0)),
  (1, (821298, 0)),
  (2, (78276, 0)),
  (3, (135752, 0)),
  (4, (786480, 0)),
  (5, (524320, 0)),
  (6, (12480, 0)),
  (7, (8320, 0)),
  (8, (15616, 0)),
  (9, (5632, 0)),
  (10, (15360, 0)),
  (11, (10240, 0)),
  (12, (438272, 0)),
  (13, (876544, 0)),
  (14, (344064, 0)),
  (15, (688128, 0)),
  (16, (983040, 0)),
  (17, (655360, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (314387, 0)),
  (1, (541729, 0)),
  (2, (78276, 0)),
  (3, (135752, 0)),
  (4, (576547, 0)),
  (5, (296978, 0)),
  (6, (201548, 0)),
  (7, (144072, 0)),
  (8, (15616, 0)),
  (9, (5632, 0)),
  (10, (5888, 0)),
  (11, (15872, 0)),
  (12, (135698, 0)),
  (13, (78129, 0)),
  (14, (821448, 0)),
  (15, (314444, 0)),
  (16, (5782, 0)),
  (17, (15741, 0)),
  (18, (6821, 0)),
  (19, (12282, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block030
