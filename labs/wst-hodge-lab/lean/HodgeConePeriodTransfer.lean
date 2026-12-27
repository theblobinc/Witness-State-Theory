import Mathlib.Tactic.Ring

/-! Exact integral arithmetic cone operator acting on surface period
vectors. The geometric identification of this operator with j_*p^*
is a separate comparison theorem. The identity here transports any
verified integral linear relation without dividing by 3. -/
namespace WST.Hodge.ConePeriodTransfer

def index (g0 g1 g2 : Fin 6) : Nat :=
  ((g0.val+1)%6)*36 + ((g1.val+1)%6)*6 + (g2.val+1)%6

def delta (g3 g4 : Fin 6) : Int :=
  let t := (g3.val + 6 - g4.val)%6
  if t=0 then 1 else if t=1 then -1 else 0

def transfer (v : Nat → Int) (g0 g1 g2 g3 g4 : Fin 6) : Int :=
  v (index g0 g1 g2) * delta g3 g4

theorem index_bound (g0 g1 g2 : Fin 6) : index g0 g1 g2 < 216 := by
  unfold index
  omega

theorem transfer_add (v w : Nat → Int) (g0 g1 g2 g3 g4 : Fin 6) :
    transfer (fun j => v j+w j) g0 g1 g2 g3 g4 =
      transfer v g0 g1 g2 g3 g4 + transfer w g0 g1 g2 g3 g4 := by
  unfold transfer
  ring

theorem sum_mul (xs : List Int) (c : Int) :
    (xs.map (fun x => x*c)).sum = xs.sum*c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, add_mul]

theorem transfer_compact_relation (vs : List (Nat → Int)) (D : Nat → Int)
    (h : ∀ j, j<216 → (vs.map (fun v => v j)).sum = 3*D j)
    (g0 g1 g2 g3 g4 : Fin 6) :
    (vs.map (fun v => transfer v g0 g1 g2 g3 g4)).sum =
      3*transfer D g0 g1 g2 g3 g4 := by
  have hi := index_bound g0 g1 g2
  have hrel := h (index g0 g1 g2) hi
  calc
    _ = ((vs.map (fun v => v (index g0 g1 g2))).map (fun z => z*delta g3 g4)).sum := by
      simp [transfer, List.map_map, Function.comp_def]
    _ = (vs.map (fun v => v (index g0 g1 g2))).sum * delta g3 g4 := sum_mul _ _
    _ = _ := by rw [hrel]; unfold transfer; ring

#print axioms index_bound
#print axioms transfer_add
#print axioms sum_mul
#print axioms transfer_compact_relation
end WST.Hodge.ConePeriodTransfer
