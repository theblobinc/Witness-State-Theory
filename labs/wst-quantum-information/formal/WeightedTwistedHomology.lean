import Lean

namespace WeightedTwistedHomology

-- Decoded scalar boundary along two consecutive directed edges.
theorem transported_boundary_cancellation (a t u : Int) :
    (t*a - a) + (u*(t*a) - t*a) = u*(t*a)-a := by omega

theorem flat_path_boundary (a t u : Int) (h : u*(t*a)=a) :
    (t*a-a)+(u*(t*a)-t*a)=0 := by omega

theorem scaling_no_fixed (x : Int) (h : 2*x=x) : x=0 := by omega

-- A change of basis is represented abstractly by a bijection.
theorem conjugate_fixed (f g : Int → Int) (x : Int)
    (h : f x=x) : g (f x)=g x := by rw [h]

end WeightedTwistedHomology
