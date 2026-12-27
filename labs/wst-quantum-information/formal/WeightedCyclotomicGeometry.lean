import Lean

namespace WeightedCyclotomicGeometry

-- Decoded Gaussian integer coordinates of the order-four specialization.
def add (p q : Int × Int) : Int × Int := (p.1+q.1,p.2+q.2)
def turn (p : Int × Int) : Int × Int := (-p.2,p.1)
def normSq (p : Int × Int) : Int := p.1*p.1+p.2*p.2

theorem four_turns (p : Int × Int) :
    turn (turn (turn (turn p))) = p := by
  cases p
  simp [turn]

theorem square_closure (a b : Int) :
    add (add (add (a,b) (turn (a,b))) (turn (turn (a,b))))
      (turn (turn (turn (a,b)))) = (0,0) := by
  simp [add, turn]
  omega

theorem unit_square_edges :
    normSq (1,0)=1 ∧ normSq (0,1)=1 ∧
    normSq (-1,0)=1 ∧ normSq (0,-1)=1 := by decide

theorem shared_edge_residual (a b : Int × Int) :
    (a.1-b.1,a.2-b.2) = (0,0) ↔ a=b := by
  cases a with
  | mk x y =>
    cases b with
    | mk u v =>
      simp
      omega

end WeightedCyclotomicGeometry
