import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block102
def trace : Trace 12 := [
  (0, (3563, 0)),
  (1, (2966, 0)),
  (2, (828, 0)),
  (3, (552, 0)),
  (4, (816, 0)),
  (5, (544, 0)),
  (6, (576, 0)),
  (7, (896, 0)),
  (8, (2816, 0)),
  (9, (1536, 0)),
  (10, (3072, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (3563, 0)),
  (1, (1661, 0)),
  (2, (3799, 0)),
  (3, (1897, 0)),
  (4, (3559, 0)),
  (5, (1657, 0)),
  (6, (2518, 0)),
  (7, (3691, 0)),
  (8, (1771, 0)),
  (9, (3478, 0)),
  (10, (2519, 0)),
  (11, (1982, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block102
