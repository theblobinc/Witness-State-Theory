import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TameP2Block063
def trace : Trace 20 := [
  (0, (49859, 0)),
  (1, (33154, 0)),
  (2, (993340, 0)),
  (3, (660520, 0)),
  (4, (794800, 0)),
  (5, (528480, 0)),
  (6, (3264, 0)),
  (7, (2176, 0)),
  (8, (768, 0)),
  (9, (512, 0)),
  (10, (5120, 0)),
  (11, (10240, 0)),
  (12, (1036288, 0)),
  (13, (352256, 0)),
  (14, (1032192, 0)),
  (15, (688128, 0)),
  (16, (65536, 0)),
  (17, (131072, 0)),
  (18, (262144, 0)),
  (19, (524288, 0))
]
def rows : List (Fin 20 × Row 20) := [
  (0, (49859, 0)),
  (1, (17217, 0)),
  (2, (993340, 0)),
  (3, (343060, 0)),
  (4, (794800, 0)),
  (5, (274640, 0)),
  (6, (214797, 0)),
  (7, (183819, 0)),
  (8, (49603, 0)),
  (9, (16961, 0)),
  (10, (337940, 0)),
  (11, (670760, 0)),
  (12, (205363, 0)),
  (13, (78609, 0)),
  (14, (280644, 0)),
  (15, (836812, 0)),
  (16, (11963, 0)),
  (17, (14301, 0)),
  (18, (15023, 0)),
  (19, (8181, 0))
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin 20 => i) := by decide
theorem checked : rows.all (fun ir => rowCheck 2 trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end TameP2Block063
