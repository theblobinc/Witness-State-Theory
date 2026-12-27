import Lean

namespace WeightedAssemblyPaths

-- Decoded integer affine maps; no certification of the Python implementation.
def applyMap (a b x : Int) : Int := a*x+b

theorem three_hop_example (x : Int) :
    applyMap 3 1 (applyMap 1 0 (applyMap 2 1 x)) = 6*x+4 := by
  unfold applyMap
  omega

theorem alternate_paths_collapse_only :
    (fun x y : Int => 6*x+4) 0 0 = (fun x y : Int => 6*y+4) 0 0 ∧
    (fun x y : Int => 6*x+4) 1 0 ≠ (fun x y : Int => 6*y+4) 1 0 := by decide

theorem same_vertex_not_same_port :
    ("B", "f1", "a") ≠ ("B", "f2", "a") := by decide

end WeightedAssemblyPaths
