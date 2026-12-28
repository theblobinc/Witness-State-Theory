import HodgeGeneralPrismOperator
import Mathlib.Algebra.Homology.Homotopy

/-! Degree zero and packaged actual ordinary singular-chain homotopy.
Relative support and quotient descent are separate. -/
namespace WST.Hodge.GeneralPrismHomotopy
open CategoryTheory Limits Convexity AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.GeneralPrismAffine WST.Hodge.GeneralPrismFaces
open WST.Hodge.GeneralPrismGenerator WST.Hodge.GeneralPrismOperator
noncomputable section

theorem prism_chain_zero {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) :
    prismOp H 0 ≫ (absC Y).d 1 0 =
      (singularF.map (endpoint H time1)).f 0 - (singularF.map (endpoint H time0)).f 0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ (prismOp H 0 ≫ (absC Y).d 1 0) =
    absGen s ≫ ((singularF.map (endpoint H time1)).f 0 - (singularF.map (endpoint H time0)).f 0)
  rw [← Category.assoc,absGen_prism,Preadditive.comp_sub,absGen_map,absGen_map]
  have h : prismGen H s = absGen (prismSimplex H s 0) := by
    unfold prismGen
    rw [Fin.sum_univ_one]
    simp
  rw [h,absGen_boundary,Fin.sum_univ_two]
  simp only [Fin.val_zero,pow_zero,one_zsmul,prism_top_face,Fin.val_one,pow_one,
    neg_one_zsmul,← sub_eq_add_neg]
  rw [show (1 : Fin 2) = Fin.last 1 by decide,show (0 : Fin 1) = Fin.last 0 by decide,
    prism_bottom_face]

def prismComponent {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) (i j : ℕ) :
    (absC X).X i ⟶ (absC Y).X j :=
  if h : i+1 = j then prismOp H i ≫ eqToHom (congrArg (absC Y).X h) else 0

theorem prismComponent_succ {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) (i : ℕ) :
    prismComponent H i (i+1) = prismOp H i := by
  simp [prismComponent]

def actualSingularHomotopy {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) :
    Homotopy (singularF.map (endpoint H time1)) (singularF.map (endpoint H time0)) where
  hom := prismComponent H
  zero i j h := by
    change ¬ i+1 = j at h
    simp [prismComponent,h]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,prismComponent_succ,zero_add]
      exact sub_eq_iff_eq_add.mp (prism_chain_zero H).symm
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex,prismComponent_succ,prismComponent_succ]
      simpa only [add_comm ((absC X).d (n+1) n ≫ prismOp H n)]
        using sub_eq_iff_eq_add.mp (prism_chain_identity H n).symm

#print axioms prism_chain_zero
#print axioms prismComponent_succ
#print axioms actualSingularHomotopy
end
end WST.Hodge.GeneralPrismHomotopy
