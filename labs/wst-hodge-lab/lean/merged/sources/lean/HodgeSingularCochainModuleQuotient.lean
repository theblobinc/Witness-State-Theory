import HodgeSingularCapQuotient
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic.Abel
/-! Independent actual integral degree-two singular cochain quotient
equivalence: the explicit cocycle Setoid quotient is identified with
the ℤ-module quotient of the actual differential kernel by the actual
coboundary image. No chain module quotient, cap module map, categorical
cohomology identification, relative support or geometry asserted. -/
namespace WST.Hodge.SingularCochainModuleQuotient
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open WST.Hodge.SingularAlexanderWhitney (Cochain)
open WST.Hodge.SingularCapDifferential (boundary)
open WST.Hodge.SingularCapQuotient
  (Cocycle2 cocycleRel cocycleSetoid H2co coboundary_cocycle)
noncomputable section
def coboundaryAdd (T : TopCat) (n : ℕ) : Cochain T n →+ Cochain T (n+1) where
  toFun a := boundary T n ≫ a
  map_zero' := by simp
  map_add' a b := by simp [Preadditive.comp_add]

def coboundaryLinear (T : TopCat) (n : ℕ) : Cochain T n →ₗ[ℤ] Cochain T (n+1) :=
  (coboundaryAdd T n).toIntLinearMap

def cocycleKernel (T : TopCat) : Submodule ℤ (Cochain T 2) :=
  LinearMap.ker (coboundaryLinear T 2)

def coboundaryToKernel (T : TopCat) : Cochain T 1 →ₗ[ℤ] cocycleKernel T :=
  (coboundaryLinear T 1).codRestrict (cocycleKernel T) (fun b => coboundary_cocycle T b)

def coboundarySubmodule (T : TopCat) : Submodule ℤ (cocycleKernel T) :=
  LinearMap.range (coboundaryToKernel T)

abbrev CochainModule (T : TopCat) := (cocycleKernel T) ⧸ coboundarySubmodule T

def cocycleToKernel (T : TopCat) (a : Cocycle2 T) : cocycleKernel T := ⟨a.1,a.2⟩
def kernelToCocycle (T : TopCat) (a : cocycleKernel T) : Cocycle2 T := ⟨a.1,a.2⟩

theorem cochain_relation_iff (T : TopCat) (x y : Cocycle2 T) :
    cocycleRel T x y ↔
      (Submodule.Quotient.mk (cocycleToKernel T x) : CochainModule T) =
        Submodule.Quotient.mk (cocycleToKernel T y) := by
  rw [Submodule.Quotient.eq' (coboundarySubmodule T)]
  constructor
  · rintro ⟨b,hb⟩
    refine ⟨b,?_⟩
    apply Subtype.ext
    change boundary T 1 ≫ b = -x.1+y.1
    rw [←hb]
    abel
  · rintro ⟨b,hb⟩
    refine ⟨b,?_⟩
    have h := congrArg (fun z : cocycleKernel T => (z : Cochain T 2)) hb
    change boundary T 1 ≫ b = -x.1+y.1 at h
    rw [h]
    abel

def cochainToModule (T : TopCat) : H2co T → CochainModule T :=
  Quotient.lift (fun x => Submodule.Quotient.mk (cocycleToKernel T x))
    (fun x y h => (cochain_relation_iff T x y).mp h)

theorem cochainToModule_bijective (T : TopCat) :
    Function.Bijective (cochainToModule T) := by
  constructor
  · intro x y
    refine Quotient.inductionOn₂ x y ?_
    intro a b h
    exact Quotient.sound ((cochain_relation_iff T a b).mpr h)
  · intro q
    obtain ⟨x,rfl⟩ := Submodule.Quotient.mk_surjective (p := coboundarySubmodule T) q
    exact ⟨Quotient.mk (cocycleSetoid T) (kernelToCocycle T x),rfl⟩

def cochainEquiv (T : TopCat) : H2co T ≃ CochainModule T :=
  Equiv.ofBijective (cochainToModule T) (cochainToModule_bijective T)

theorem cochainEquiv_mk (T : TopCat) (x : cocycleKernel T) :
    cochainEquiv T (Quotient.mk (cocycleSetoid T) (kernelToCocycle T x)) =
      Submodule.Quotient.mk x := rfl

#print axioms cochain_relation_iff
#print axioms cochainToModule_bijective
#print axioms cochainEquiv
#print axioms cochainEquiv_mk
end
end WST.Hodge.SingularCochainModuleQuotient
