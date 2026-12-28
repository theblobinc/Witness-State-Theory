import HodgeSingularCapCochainLinearity
import Mathlib.Tactic.Abel
/-! Actual integral singular cycle/cocycle quotient cap assembly
at p=2,n=4. Cycles and cocycles are actual differential kernels,
boundary/coboundary equivalence uses actual adjacent differential
images, and the cap pairing descends by both qualified representative
difference identities. This explicit quotient presentation is not yet
identified with Mathlib categorical homology/cohomology objects.
No relative support or Thom/Chern comparison is asserted. -/
namespace WST.Hodge.SingularCapQuotient
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open WST.Hodge.SingularAlexanderWhitney (Chains Coeff Cochain singularSet cap)
open WST.Hodge.SingularCapDifferential (boundary)
open WST.Hodge.SingularCapNeighbor (cap_cycle chain_representative_difference)
open WST.Hodge.SingularCapCochainLinearity (cochain_representative_difference)
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
noncomputable section

-- n is the lower index of the differential, so Cycle T 3 means Z4.
abbrev Cycle (T : TopCat) (n : ℕ) :=
  {z : Chains T (n+1) // boundary T n z=0}
abbrev Cocycle2 (T : TopCat) :=
  {a : Cochain T 2 // boundary T 2 ≫ a=0}

theorem boundary_comp_boundary (T : TopCat) (n : ℕ) :
    boundary T (n+1) ≫ boundary T n=0 := by
  exact ((singularSet T).chainComplex Coeff).d_comp_d (n+2) (n+1) n

theorem boundary_boundary (T : TopCat) (n : ℕ) (w : Chains T (n+2)) :
    boundary T n (boundary T (n+1) w)=0 := by
  have h := congrArg (fun f : Chains T (n+2) ⟶ Chains T n => f w) (boundary_comp_boundary T n)
  exact h

def boundaryCycle (T : TopCat) (n : ℕ) (w : Chains T (n+2)) : Cycle T n :=
  ⟨boundary T (n+1) w,boundary_boundary T n w⟩

def zeroCycle (T : TopCat) (n : ℕ) : Cycle T n :=
  ⟨0,by simp⟩

theorem coboundary_cocycle (T : TopCat) (b : Cochain T 1) :
    boundary T 2 ≫ (boundary T 1 ≫ b)=0 := by
  rw [← Category.assoc,boundary_comp_boundary T 1,zero_comp]

def coboundaryCocycle (T : TopCat) (b : Cochain T 1) : Cocycle2 T :=
  ⟨boundary T 1 ≫ b,coboundary_cocycle T b⟩

def zeroCocycle (T : TopCat) : Cocycle2 T := ⟨0,by simp⟩

def cycleRel (T : TopCat) (n : ℕ) (x y : Cycle T n) : Prop :=
  ∃ w : Chains T (n+2), y.1-x.1=boundary T (n+1) w

def cocycleRel (T : TopCat) (x y : Cocycle2 T) : Prop :=
  ∃ b : Cochain T 1, y.1-x.1=boundary T 1 ≫ b

theorem cycle_refl (T : TopCat) (n : ℕ) (x : Cycle T n) : cycleRel T n x x := by
  exact ⟨0,by simp⟩

theorem cycle_symm (T : TopCat) (n : ℕ) (x y : Cycle T n)
    (h : cycleRel T n x y) : cycleRel T n y x := by
  obtain ⟨w,hw⟩ := h
  refine ⟨-w,?_⟩
  rw [map_neg,← hw]
  abel

theorem cycle_trans (T : TopCat) (n : ℕ) (x y z : Cycle T n)
    (h : cycleRel T n x y) (h' : cycleRel T n y z) : cycleRel T n x z := by
  obtain ⟨w,hw⟩ := h
  obtain ⟨v,hv⟩ := h'
  refine ⟨w+v,?_⟩
  rw [map_add,← hw,← hv]
  abel

theorem cocycle_refl (T : TopCat) (x : Cocycle2 T) : cocycleRel T x x := by
  exact ⟨0,by simp⟩

theorem cocycle_symm (T : TopCat) (x y : Cocycle2 T)
    (h : cocycleRel T x y) : cocycleRel T y x := by
  obtain ⟨b,hb⟩ := h
  refine ⟨-b,?_⟩
  rw [Preadditive.comp_neg,← hb]
  abel

theorem cocycle_trans (T : TopCat) (x y z : Cocycle2 T)
    (h : cocycleRel T x y) (h' : cocycleRel T y z) : cocycleRel T x z := by
  obtain ⟨b,hb⟩ := h
  obtain ⟨c,hc⟩ := h'
  refine ⟨b+c,?_⟩
  rw [Preadditive.comp_add,← hb,← hc]
  abel

def cycleSetoid (T : TopCat) (n : ℕ) : Setoid (Cycle T n) where
  r := cycleRel T n
  iseqv := ⟨cycle_refl T n,fun h => cycle_symm T n _ _ h,
    fun h h' => cycle_trans T n _ _ _ h h'⟩

def cocycleSetoid (T : TopCat) : Setoid (Cocycle2 T) where
  r := cocycleRel T
  iseqv := ⟨cocycle_refl T,fun h => cocycle_symm T _ _ h,
    fun h h' => cocycle_trans T _ _ _ h h'⟩

abbrev HC (T : TopCat) (n : ℕ) := Quotient (cycleSetoid T n)
abbrev H2co (T : TopCat) := Quotient (cocycleSetoid T)
abbrev H4quot (T : TopCat) := HC T 3
abbrev H2quot (T : TopCat) := HC T 1

theorem boundary_class_zero (T : TopCat) (n : ℕ) (w : Chains T (n+2)) :
    Quotient.mk (cycleSetoid T n) (zeroCycle T n)=
      Quotient.mk (cycleSetoid T n) (boundaryCycle T n w) := by
  apply Quotient.sound
  exact ⟨w,by simp [boundaryCycle,zeroCycle]⟩

theorem coboundary_class_zero (T : TopCat) (b : Cochain T 1) :
    Quotient.mk (cocycleSetoid T) (zeroCocycle T)=
      Quotient.mk (cocycleSetoid T) (coboundaryCocycle T b) := by
  apply Quotient.sound
  exact ⟨b,by simp [coboundaryCocycle,zeroCocycle]⟩

def capCycle (T : TopCat) (a : Cocycle2 T) (z : Cycle T 3) : Cycle T 1 :=
  ⟨cap T 2 2 a.1 z.1,cap_cycle T a.1 a.2 z.1 z.2⟩

theorem capCycle_chain_related (T : TopCat) (a : Cocycle2 T) (x y : Cycle T 3)
    (h : cycleRel T 3 x y) : cycleRel T 1 (capCycle T a x) (capCycle T a y) := by
  obtain ⟨w,hw⟩ := h
  exact ⟨cap T 2 3 a.1 w,chain_representative_difference T a.1 a.2 x.1 y.1 w hw⟩

theorem capCycle_cochain_related (T : TopCat) (a b : Cocycle2 T) (z : Cycle T 3)
    (h : cocycleRel T a b) : cycleRel T 1 (capCycle T a z) (capCycle T b z) := by
  obtain ⟨c,hc⟩ := h
  exact ⟨cap T 1 3 c z.1,cochain_representative_difference T a.1 b.1 c hc z.1 z.2⟩

def capByCocycle (T : TopCat) (a : Cocycle2 T) : H4quot T → H2quot T :=
  Quotient.lift (fun z => Quotient.mk (cycleSetoid T 1) (capCycle T a z))
    (fun x y h => Quotient.sound (capCycle_chain_related T a x y h))

theorem capByCocycle_mk (T : TopCat) (a : Cocycle2 T) (z : Cycle T 3) :
    capByCocycle T a (Quotient.mk (cycleSetoid T 3) z)=
      Quotient.mk (cycleSetoid T 1) (capCycle T a z) := rfl

theorem capByCocycle_related (T : TopCat) (a b : Cocycle2 T) (h : cocycleRel T a b) :
    capByCocycle T a=capByCocycle T b := by
  funext z
  refine Quotient.inductionOn z ?_
  intro x
  rw [capByCocycle_mk,capByCocycle_mk]
  exact Quotient.sound (capCycle_cochain_related T a b x h)

def capQuotient (T : TopCat) : H2co T → H4quot T → H2quot T :=
  Quotient.lift (capByCocycle T) (fun a b h => capByCocycle_related T a b h)

theorem capQuotient_mk (T : TopCat) (a : Cocycle2 T) (z : Cycle T 3) :
    capQuotient T (Quotient.mk (cocycleSetoid T) a) (Quotient.mk (cycleSetoid T 3) z)=
      Quotient.mk (cycleSetoid T 1) (capCycle T a z) := rfl

#print axioms boundary_comp_boundary
#print axioms boundary_boundary
#print axioms coboundary_cocycle
#print axioms cycle_refl
#print axioms cycle_symm
#print axioms cycle_trans
#print axioms cocycle_refl
#print axioms cocycle_symm
#print axioms cocycle_trans
#print axioms boundary_class_zero
#print axioms coboundary_class_zero
#print axioms capCycle_chain_related
#print axioms capCycle_cochain_related
#print axioms capByCocycle_mk
#print axioms capByCocycle_related
#print axioms capQuotient
#print axioms capQuotient_mk
end
end WST.Hodge.SingularCapQuotient
