import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block108
def trace : Trace 20 := [
  (0, (241675, 0)),
  (1, (155654, 0)),
  (2, (49164, 0)),
  (3, (32776, 0)),
  (4, (264048, 0)),
  (5, (790240, 0)),
  (6, (789696, 0)),
  (7, (526464, 0)),
  (8, (382720, 0)),
  (9, (1031680, 0)),
  (10, (998400, 0)),
  (11, (665600, 0)),
  (12, (1019904, 0)),
  (13, (385024, 0)),
  (14, (1032192, 0)),
  (15, (688128, 0)),
  (16, (327680, 0)),
  (17, (655360, 0)),
  (18, (262144, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (241675, 0)),
  (1, (155654, 0)),
  (2, (225287, 0)),
  (3, (102409, 0)),
  (4, (264048, 0)),
  (5, (790240, 0)),
  (6, (527280, 0)),
  (7, (263776, 0)),
  (8, (70476, 0)),
  (9, (209608, 0)),
  (10, (140172, 0)),
  (11, (70216, 0)),
  (12, (183822, 0)),
  (13, (214791, 0)),
  (14, (270432, 0)),
  (15, (536752, 0)),
  (16, (586290, 0)),
  (17, (807699, 0)),
  (18, (848674, 0)),
  (19, (282931, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block108
