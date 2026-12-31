import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block066
def trace : Trace 12 := [
  (0, (2941, 0)),
  (1, (3478, 0)),
  (2, (2108, 0)),
  (3, (1064, 0)),
  (4, (2096, 0)),
  (5, (1056, 0)),
  (6, (3264, 0)),
  (7, (2176, 0)),
  (8, (2816, 0)),
  (9, (1536, 0)),
  (10, (1024, 0)),
  (11, (2048, 0))
]
def rows : List (Fin 12 × Row 12) := [
  (0, (2941, 0)),
  (1, (3478, 0)),
  (2, (3799, 0)),
  (3, (2494, 0)),
  (4, (3803, 0)),
  (5, (2486, 0)),
  (6, (1981, 0)),
  (7, (2518, 0)),
  (8, (3563, 0)),
  (9, (2966, 0)),
  (10, (3689, 0)),
  (11, (1982, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 12 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block066
