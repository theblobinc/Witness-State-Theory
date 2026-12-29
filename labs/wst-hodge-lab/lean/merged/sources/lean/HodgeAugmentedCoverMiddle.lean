import HodgeAugmentedSmallCover
import Mathlib.Algebra.Homology.Homotopy

/-! Actual middle product contraction for the shifted augmented small
cover row from supplied contractions of its two actual chart complexes. -/
noncomputable section
namespace WST.Hodge.AugmentedCoverMiddle
open CategoryTheory Limits
open WST.Hodge.AugmentedSmallCover
variable (X : TopCat.{0}) (U V : Set X)
variable (hU : Homotopy (𝟙 (DU X U)) 0) (hV : Homotopy (𝟙 (DV X V)) 0)

def midFamily (i j : ℕ) : (middle X U V).X i ⟶ (middle X U V).X j :=
  productMap X U V (hU.hom i j) (hV.hom i j)

theorem mid_bottom :
    midFamily X U V hU hV 0 1 ≫ (middle X U V).d 1 0 = 𝟙 _ := by
  have hu : hU.hom 0 1 ≫ (DU X U).d 1 0 = 𝟙 _ := by
    have hh := hU.comm 0
    rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex] at hh
    simpa using hh.symm
  have hv : hV.hom 0 1 ≫ (DV X V).d 1 0 = 𝟙 _ := by
    have hh := hV.comm 0
    rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex] at hh
    simpa using hh.symm
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply Prod.ext
  · exact congrArg (fun f : (DU X U).X 0 ⟶ (DU X U).X 0 => f x.1) hu
  · exact congrArg (fun f : (DV X V).X 0 ⟶ (DV X V).X 0 => f x.2) hv

theorem mid_positive (n : ℕ) :
    (middle X U V).d (n+1) n ≫ midFamily X U V hU hV n (n+1) +
    midFamily X U V hU hV (n+1) (n+2) ≫ (middle X U V).d (n+2) (n+1) = 𝟙 _ := by
  have hu : (DU X U).d (n+1) n ≫ hU.hom n (n+1) +
      hU.hom (n+1) (n+2) ≫ (DU X U).d (n+2) (n+1) = 𝟙 _ := by
    have hh := hU.comm (n+1)
    rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex] at hh
    simpa using hh.symm
  have hv : (DV X V).d (n+1) n ≫ hV.hom n (n+1) +
      hV.hom (n+1) (n+2) ≫ (DV X V).d (n+2) (n+1) = 𝟙 _ := by
    have hh := hV.comm (n+1)
    rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex] at hh
    simpa using hh.symm
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply Prod.ext
  · exact congrArg (fun f : (DU X U).X (n+1) ⟶ (DU X U).X (n+1) => f x.1) hu
  · exact congrArg (fun f : (DV X V).X (n+1) ⟶ (DV X V).X (n+1) => f x.2) hv

def middleContraction : Homotopy (𝟙 (middle X U V)) 0 where
  hom := midFamily X U V hU hV
  zero i j hij := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext
    · change hU.hom i j x.1 = 0
      rw [hU.zero i j hij]; rfl
    · change hV.hom i j x.2 = 0
      rw [hV.zero i j hij]; rfl
  comm n := by
    cases n with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex]
      change 𝟙 _ = 0 + midFamily X U V hU hV 0 1 ≫ (middle X U V).d 1 0 + 0
      rw [zero_add,add_zero,mid_bottom]
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex]
      change 𝟙 _ = (middle X U V).d (n+1) n ≫ midFamily X U V hU hV n (n+1) +
        midFamily X U V hU hV (n+1) (n+2) ≫ (middle X U V).d (n+2) (n+1) + 0
      rw [add_zero,mid_positive]

include hU hV in
theorem middleHomology_isZero (n : ℕ) : IsZero ((middle X U V).homology n) :=
  (IsZero.iff_id_eq_zero _).mpr (by simpa using (middleContraction X U V hU hV).homologyMap_eq n)

#print axioms mid_bottom
#print axioms mid_positive
#print axioms middleContraction
#print axioms middleHomology_isZero
end WST.Hodge.AugmentedCoverMiddle
