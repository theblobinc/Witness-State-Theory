import HodgeSupportedSingularCap
import HodgeSingularCapQuotient
/-! Degree-two relative cohomology class to actual absolute cap class.
The genuine relative cochain kernel/image quotient maps to the actual
ambient cocycle quotient; composing with the existing integral cap
quotient gives H²(T,A;ℤ) × H₄(T;ℤ) → H₂(T;ℤ), with representative
evaluation agreeing with the supported relative chain cap after
projection. Relative homology-source descent and support excision
remain separate. -/
namespace WST.Hodge.SupportedCapCohomology
open CategoryTheory AlgebraicTopology
open WST.Hodge.SingularAlexanderWhitney (Cochain Chains cap)
open WST.Hodge.SingularCapDifferential (boundary)
open WST.Hodge.SingularCapQuotient
  (Cocycle2 cocycleRel cocycleSetoid H2co H4quot H2quot Cycle cycleSetoid capQuotient capQuotient_mk capCycle)
open WST.Hodge.RelativeSingularCohomology
  (relChains cochains delta cocycles coboundaryIntoCocyclesAt relativeCohomology2 imageSub absC)
open WST.Hodge.SupportedSingularCap (ambientCochain ambient_delta supportedCap supportedCap_mkQ)
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 10000
variable (T : TopCat.{0}) (A : Set T)
local instance relativeModule (n : ℕ) : Module ℤ (relChains T A n) :=
  Submodule.Quotient.module (imageSub T A n)
local instance cocycleModule (n : ℕ) : Module ℤ (cocycles T A n) :=
  (cocycles T A n).module

theorem ambient_zero (p : ℕ) : ambientCochain T A p 0=0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

theorem ambient_sub (p : ℕ) (a b : cochains T A p) :
    ambientCochain T A p (a-b)=ambientCochain T A p a-ambientCochain T A p b := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

def ambientCocycle (a : cocycles T A 2) : Cocycle2 T :=
  ⟨ambientCochain T A 2 a.val, by
    have h : delta T A 2 a.val=0 := a.property
    rw [←ambient_delta,h,ambient_zero]⟩

theorem ambientCocycle_related (x y : cocycles T A 2)
    (h : (Submodule.Quotient.mk x : relativeCohomology2 T A)=Submodule.Quotient.mk y) :
    cocycleRel T (ambientCocycle T A x) (ambientCocycle T A y) := by
  rw [Submodule.Quotient.eq' (LinearMap.range (coboundaryIntoCocyclesAt T A 1))] at h
  obtain ⟨b,hb⟩ := h
  have hv := congrArg (fun z : cocycles T A 2 => (z : cochains T A 2)) hb
  change delta T A 1 b = -x.val+y.val at hv
  have hd : y.val-x.val=delta T A 1 b := by rw [hv]; abel
  refine ⟨ambientCochain T A 1 b,?_⟩
  change ambientCochain T A 2 y.val-ambientCochain T A 2 x.val =
    boundary T 1 ≫ ambientCochain T A 1 b
  rw [←ambient_sub,hd,ambient_delta]

def relativeToAmbientClass : relativeCohomology2 T A → H2co T :=
  Quotient.lift (fun x => Quotient.mk (cocycleSetoid T) (ambientCocycle T A x))
    (fun x y h => Quotient.sound (ambientCocycle_related T A x y (Quotient.sound h)))

theorem relativeToAmbientClass_mk (a : cocycles T A 2) :
    relativeToAmbientClass T A (Submodule.Quotient.mk a)=
      Quotient.mk (cocycleSetoid T) (ambientCocycle T A a) := rfl

def supportedClassCap (a : relativeCohomology2 T A) (z : H4quot T) : H2quot T :=
  capQuotient T (relativeToAmbientClass T A a) z

theorem supportedClassCap_mk (a : cocycles T A 2) (z : Cycle T 3) :
    supportedClassCap T A (Submodule.Quotient.mk a) (Quotient.mk (cycleSetoid T 3) z)=
      Quotient.mk (cycleSetoid T 1) (capCycle T (ambientCocycle T A a) z) := rfl

theorem supportedClassCap_representative (a : cocycles T A 2) (z : Cycle T 3) :
    (capCycle T (ambientCocycle T A a) z).val =
      supportedCap T A 2 2 a.val ((imageSub T A 4).mkQ z.val) := by
  exact (supportedCap_mkQ T A 2 2 a.val z.val).symm

#print axioms ambient_zero
#print axioms ambient_sub
#print axioms ambientCocycle
#print axioms ambientCocycle_related
#print axioms relativeToAmbientClass
#print axioms relativeToAmbientClass_mk
#print axioms supportedClassCap
#print axioms supportedClassCap_mk
#print axioms supportedClassCap_representative
end
end WST.Hodge.SupportedCapCohomology
