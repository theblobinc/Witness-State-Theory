import HodgeSupportedCapCohomology
/-! Actual supported cap on the relative H4 source: actual neighboring
relative-chain cap differentials, both boundary-change identities,
and descent from the genuine relative integral cohomology quotient and
explicit actual relative singular cycle quotient to the absolute singular
cycle quotient. No identification with categorical homology, support
excision, Thom/Chern comparison or local duality asserted. -/
namespace WST.Hodge.SupportedCapRelativeHomology
open CategoryTheory AlgebraicTopology
open WST.Hodge.SingularAlexanderWhitney (Cochain Chains cap)
open WST.Hodge.SingularCapDifferential (boundary)
open WST.Hodge.SingularCapNeighbor (cap_zero cap_differential_2_5 cap_differential_1_4)
open WST.Hodge.SingularCapCochainLinearity (cap_cochain_sub)
open WST.Hodge.SingularCapQuotient (Cycle cycleSetoid cycleRel H2quot)
open WST.Hodge.RelativeSingularCohomology
  (absC imageSub relChains relD relD_mkQ cochains delta cocycles coboundaryIntoCocyclesAt relativeCohomology2)
open WST.Hodge.SupportedSingularCap
  (ambientCochain supportedCap supportedCap_mkQ ambient_delta supported_cap_differential_2_4)
open WST.Hodge.SupportedCapCohomology (ambient_zero ambient_sub)
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000
variable (T : TopCat.{0}) (A : Set T)
local instance relativeModule (n : ℕ) : Module ℤ (relChains T A n) :=
  Submodule.Quotient.module (imageSub T A n)
local instance cocycleModule (n : ℕ) : Module ℤ (cocycles T A n) :=
  (cocycles T A n).module

theorem supported_zero (p q : ℕ) (z : relChains T A (p+q)) :
    supportedCap T A p q (0 : cochains T A p) z=0 := by
  obtain ⟨x,rfl⟩ := (imageSub T A (p+q)).mkQ_surjective z
  rw [supportedCap_mkQ,ambient_zero,cap_zero]
  rfl

theorem supported_sub (p q : ℕ) (a b : cochains T A p)
    (z : relChains T A (p+q)) :
    supportedCap T A p q (a-b) z =
      supportedCap T A p q a z-supportedCap T A p q b z := by
  obtain ⟨x,rfl⟩ := (imageSub T A (p+q)).mkQ_surjective z
  rw [supportedCap_mkQ,supportedCap_mkQ,supportedCap_mkQ,ambient_sub]
  exact congrArg (fun f : Chains T (p+q) ⟶ Chains T q => f x)
    (cap_cochain_sub T p q (ambientCochain T A p a) (ambientCochain T A p b))

theorem supported_diff_2_5 (a : cochains T A 2) (z : relChains T A 5) :
    supportedCap T A 2 2 a (relD T A 5 4 z) -
      supportedCap T A 3 2 (delta T A 2 a) z =
      boundary T 2 (supportedCap T A 2 3 a z) := by
  obtain ⟨x,rfl⟩ := (imageSub T A 5).mkQ_surjective z
  rw [relD_mkQ,supportedCap_mkQ,supportedCap_mkQ,supportedCap_mkQ,ambient_delta]
  exact congrArg (fun f : Chains T 5 ⟶ Chains T 2 => f x)
    (cap_differential_2_5 T (ambientCochain T A 2 a))

theorem supported_diff_1_4 (a : cochains T A 1) (z : relChains T A 4) :
    supportedCap T A 1 2 a (relD T A 4 3 z) -
      supportedCap T A 2 2 (delta T A 1 a) z =
      -(boundary T 2 (supportedCap T A 1 3 a z)) := by
  obtain ⟨x,rfl⟩ := (imageSub T A 4).mkQ_surjective z
  rw [relD_mkQ,supportedCap_mkQ,supportedCap_mkQ,supportedCap_mkQ,ambient_delta]
  exact congrArg (fun f : Chains T 4 ⟶ Chains T 2 => f x)
    (cap_differential_1_4 T (ambientCochain T A 1 a))

theorem supported_cycle (a : cocycles T A 2) (z : relChains T A 4)
    (hz : relD T A 4 3 z=0) : boundary T 1 (supportedCap T A 2 2 a.val z)=0 := by
  have ha : delta T A 2 a.val=0 := a.property
  have h := supported_cap_differential_2_4 T A a.val z
  rw [hz,map_zero,ha,supported_zero,sub_zero] at h
  exact h.symm

theorem supported_boundary (a : cocycles T A 2) (w : relChains T A 5) :
    supportedCap T A 2 2 a.val (relD T A 5 4 w)=
      boundary T 2 (supportedCap T A 2 3 a.val w) := by
  have ha : delta T A 2 a.val=0 := a.property
  have h := supported_diff_2_5 T A a.val w
  rw [ha,supported_zero,sub_zero] at h
  exact h

theorem supported_coboundary (b : cochains T A 1) (z : relChains T A 4)
    (hz : relD T A 4 3 z=0) :
    supportedCap T A 2 2 (delta T A 1 b) z=
      boundary T 2 (supportedCap T A 1 3 b z) := by
  have h := supported_diff_1_4 T A b z
  rw [hz,map_zero,zero_sub] at h
  exact neg_injective h

abbrev RelativeCycle4 := {z : relChains T A 4 // relD T A 4 3 z=0}

def relativeCycleRel (x y : RelativeCycle4 T A) : Prop :=
  ∃ w : relChains T A 5, y.val-x.val=relD T A 5 4 w

def relativeCycleSetoid : Setoid (RelativeCycle4 T A) where
  r := relativeCycleRel T A
  iseqv := ⟨fun x => ⟨0,by simp⟩,by
    intro x y h
    obtain ⟨w,hw⟩ := h
    refine ⟨-w,?_⟩
    rw [map_neg,←hw]
    abel,by
    intro x y z h h'
    obtain ⟨w,hw⟩ := h
    obtain ⟨v,hv⟩ := h'
    refine ⟨w+v,?_⟩
    rw [map_add,←hw,←hv]
    abel⟩

abbrev RelativeH4 := Quotient (relativeCycleSetoid T A)

def supportedCapCycle (a : cocycles T A 2) (z : RelativeCycle4 T A) : Cycle T 1 :=
  ⟨supportedCap T A 2 2 a.val z.val,supported_cycle T A a z.val z.property⟩

theorem supportedCapCycle_chain_related (a : cocycles T A 2) (x y : RelativeCycle4 T A)
    (h : relativeCycleRel T A x y) :
    cycleRel T 1 (supportedCapCycle T A a x) (supportedCapCycle T A a y) := by
  obtain ⟨w,hw⟩ := h
  refine ⟨supportedCap T A 2 3 a.val w,?_⟩
  change supportedCap T A 2 2 a.val y.val-supportedCap T A 2 2 a.val x.val = _
  rw [←map_sub,hw]
  exact supported_boundary T A a w

theorem supportedCapCycle_cochain_related (a b : cocycles T A 2) (z : RelativeCycle4 T A)
    (h : (Submodule.Quotient.mk a : relativeCohomology2 T A)=Submodule.Quotient.mk b) :
    cycleRel T 1 (supportedCapCycle T A a z) (supportedCapCycle T A b z) := by
  rw [Submodule.Quotient.eq' (LinearMap.range (coboundaryIntoCocyclesAt T A 1))] at h
  obtain ⟨c,hc⟩ := h
  have hv := congrArg (fun x : cocycles T A 2 => (x : cochains T A 2)) hc
  change delta T A 1 c = -a.val+b.val at hv
  have hd : b.val-a.val=delta T A 1 c := by rw [hv]; abel
  refine ⟨supportedCap T A 1 3 c z.val,?_⟩
  change supportedCap T A 2 2 b.val z.val-supportedCap T A 2 2 a.val z.val=_
  rw [←supported_sub,hd]
  exact supported_coboundary T A c z.val z.property

def supportedByCocycle (a : cocycles T A 2) : RelativeH4 T A → H2quot T :=
  Quotient.lift (fun z => Quotient.mk (cycleSetoid T 1) (supportedCapCycle T A a z))
    (fun x y h => Quotient.sound (supportedCapCycle_chain_related T A a x y h))

theorem supportedByCocycle_mk (a : cocycles T A 2) (z : RelativeCycle4 T A) :
    supportedByCocycle T A a (Quotient.mk (relativeCycleSetoid T A) z)=
      Quotient.mk (cycleSetoid T 1) (supportedCapCycle T A a z) := rfl

theorem supportedByCocycle_related (a b : cocycles T A 2)
    (h : (Submodule.Quotient.mk a : relativeCohomology2 T A)=Submodule.Quotient.mk b) :
    supportedByCocycle T A a=supportedByCocycle T A b := by
  funext z
  refine Quotient.inductionOn z ?_
  intro x
  rw [supportedByCocycle_mk,supportedByCocycle_mk]
  exact Quotient.sound (supportedCapCycle_cochain_related T A a b x h)

def supportedRelativeClassCap : relativeCohomology2 T A → RelativeH4 T A → H2quot T :=
  Quotient.lift (supportedByCocycle T A) (fun x y h =>
    supportedByCocycle_related T A x y (Quotient.sound h))

theorem supportedRelativeClassCap_mk (a : cocycles T A 2) (z : RelativeCycle4 T A) :
    supportedRelativeClassCap T A (Submodule.Quotient.mk a) (Quotient.mk (relativeCycleSetoid T A) z)=
      Quotient.mk (cycleSetoid T 1) (supportedCapCycle T A a z) := rfl

#print axioms supported_zero
#print axioms supported_sub
#print axioms supported_diff_2_5
#print axioms supported_diff_1_4
#print axioms supported_cycle
#print axioms supported_boundary
#print axioms supported_coboundary
#print axioms relativeCycleSetoid
#print axioms supportedCapCycle
#print axioms supportedCapCycle_chain_related
#print axioms supportedCapCycle_cochain_related
#print axioms supportedByCocycle_mk
#print axioms supportedByCocycle_related
#print axioms supportedRelativeClassCap
#print axioms supportedRelativeClassCap_mk
end
end WST.Hodge.SupportedCapRelativeHomology
