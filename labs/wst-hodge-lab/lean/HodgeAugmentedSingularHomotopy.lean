import HodgeAugmentedSingularComplex
import Mathlib.Algebra.Homology.Homotopy
/-! A genuine ordinary singular chain homotopy between actual
continuous-map chain maps shifts to the genuine augmented complex.
The added bottom homotopy component is zero, the degree-one
equation is the ordinary bottom homotopy equation, and all higher
equations shift literally. This applies to the qualified ordinary
singular prism homotopy without redoing its geometry. -/
namespace WST.Hodge.AugmentedSingularHomotopy
open CategoryTheory AlgebraicTopology
open WST.Hodge.SingularAlexanderWhitney (Coeff)
open WST.Hodge.RelativeSingularCohomology (absC singularF)
open WST.Hodge.AugmentedSingularComplex
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def shiftedFamily {T U : TopCat.{0}} {f g : T ⟶ U}
    (h : Homotopy (singularF.map f) (singularF.map g)) (i j : ℕ) :
    (augmented T).X i ⟶ (augmented U).X j :=
  match i,j with
  | 0,k => 0
  | k+1,0 => 0
  | k+1,l+1 => h.hom k l

theorem shiftedFamily_zero {T U : TopCat.{0}} {f g : T ⟶ U}
    (h : Homotopy (singularF.map f) (singularF.map g)) (j : ℕ) :
    shiftedFamily h 0 j=0 := rfl

theorem shiftedFamily_succ_succ {T U : TopCat.{0}} {f g : T ⟶ U}
    (h : Homotopy (singularF.map f) (singularF.map g)) (i j : ℕ) :
    shiftedFamily h (i+1) (j+1)=h.hom i j := rfl

def augHomotopy {T U : TopCat.{0}} {f g : T ⟶ U}
    (h : Homotopy (singularF.map f) (singularF.map g)) :
    Homotopy (augMap f) (augMap g) where
  hom := shiftedFamily h
  zero i j w := by
    cases i with
    | zero => rfl
    | succ i =>
      cases j with
      | zero => rfl
      | succ j =>
        exact h.zero i j (by
          intro hh
          apply w
          change i+1=j at hh
          change i+1+1=j+1
          omega)
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex]
      change 𝟙 Coeff=0+(0 : Coeff ⟶ (absC U).X 0) ≫ augmentation U+𝟙 Coeff
      simp
    | succ i =>
      cases i with
      | zero =>
        have hh := h.comm 0
        rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex] at hh
        rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex]
        change (singularF.map f).f 0 =
          augmentation T ≫ (0 : Coeff ⟶ (absC U).X 0) +
            h.hom 0 1 ≫ (absC U).d 1 0 + (singularF.map g).f 0
        simpa using hh
      | succ n =>
        have hh := h.comm (n+1)
        rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex] at hh
        rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex]
        exact hh

theorem augHomotopy_homology {T U : TopCat.{0}} {f g : T ⟶ U}
    (h : Homotopy (singularF.map f) (singularF.map g)) (n : ℕ) :
    HomologicalComplex.homologyMap (augMap f) n =
      HomologicalComplex.homologyMap (augMap g) n :=
  (augHomotopy h).homologyMap_eq n

#print axioms shiftedFamily_zero
#print axioms shiftedFamily_succ_succ
#print axioms augHomotopy
#print axioms augHomotopy_homology
end
end WST.Hodge.AugmentedSingularHomotopy
