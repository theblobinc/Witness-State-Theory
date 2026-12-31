import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block090
def trace : Trace 20 := [
  (0, (790027, 0)),
  (1, (526598, 0)),
  (2, (780, 0)),
  (3, (520, 0)),
  (4, (188592, 0)),
  (5, (102496, 0)),
  (6, (69696, 0)),
  (7, (139392, 0)),
  (8, (382720, 0)),
  (9, (1031680, 0)),
  (10, (998400, 0)),
  (11, (665600, 0)),
  (12, (438272, 0)),
  (13, (876544, 0)),
  (14, (966656, 0)),
  (15, (622592, 0)),
  (16, (65536, 0)),
  (17, (131072, 0)),
  (18, (262144, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (790027, 0)),
  (1, (263949, 0)),
  (2, (789767, 0)),
  (3, (527118, 0)),
  (4, (188592, 0)),
  (5, (225488, 0)),
  (6, (155792, 0)),
  (7, (241888, 0)),
  (8, (70449, 0)),
  (9, (209443, 0)),
  (10, (575628, 0)),
  (11, (806084, 0)),
  (12, (282914, 0)),
  (13, (848657, 0)),
  (14, (183819, 0)),
  (15, (214797, 0)),
  (16, (149001, 0)),
  (17, (232206, 0)),
  (18, (586275, 0)),
  (19, (807729, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block090
