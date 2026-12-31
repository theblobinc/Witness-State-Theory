import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block040
def trace : Trace 20 := [
  (0, (33089, 0)),
  (1, (49794, 0)),
  (2, (670780, 0)),
  (3, (337960, 0)),
  (4, (536752, 0)),
  (5, (270432, 0)),
  (6, (786624, 0)),
  (7, (524416, 0)),
  (8, (278272, 0)),
  (9, (797184, 0)),
  (10, (789504, 0)),
  (11, (526336, 0)),
  (12, (798720, 0)),
  (13, (532480, 0)),
  (14, (49152, 0)),
  (15, (32768, 0)),
  (16, (983040, 0)),
  (17, (655360, 0)),
  (18, (786432, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (33089, 0)),
  (1, (49794, 0)),
  (2, (670780, 0)),
  (3, (337960, 0)),
  (4, (536752, 0)),
  (5, (270432, 0)),
  (6, (274544, 0)),
  (7, (528528, 0)),
  (8, (144332, 0)),
  (9, (74376, 0)),
  (10, (9728, 0)),
  (11, (15104, 0)),
  (12, (6656, 0)),
  (13, (12032, 0)),
  (14, (33731, 0)),
  (15, (49473, 0)),
  (16, (343100, 0)),
  (17, (660500, 0)),
  (18, (78796, 0)),
  (19, (135492, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block040
