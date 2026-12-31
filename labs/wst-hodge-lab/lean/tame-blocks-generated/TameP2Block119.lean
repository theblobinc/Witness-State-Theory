import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block119
def trace : Trace 20 := [
  (0, (33731, 0)),
  (1, (17026, 0)),
  (2, (988180, 0)),
  (3, (337960, 0)),
  (4, (790736, 0)),
  (5, (270432, 0)),
  (6, (262208, 0)),
  (7, (524416, 0)),
  (8, (529664, 0)),
  (9, (797184, 0)),
  (10, (592896, 0)),
  (11, (460800, 0)),
  (12, (798720, 0)),
  (13, (532480, 0)),
  (14, (49152, 0)),
  (15, (32768, 0)),
  (16, (327680, 0)),
  (17, (655360, 0)),
  (18, (262144, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (33731, 0)),
  (1, (49473, 0)),
  (2, (988180, 0)),
  (3, (337960, 0)),
  (4, (790736, 0)),
  (5, (270432, 0)),
  (6, (528528, 0)),
  (7, (794848, 0)),
  (8, (836625, 0)),
  (9, (280610, 0)),
  (10, (409702, 0)),
  (11, (901341, 0)),
  (12, (606298, 0)),
  (13, (508149, 0)),
  (14, (17347, 0)),
  (15, (33089, 0)),
  (16, (660500, 0)),
  (17, (993320, 0)),
  (18, (135492, 0)),
  (19, (205448, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block119
