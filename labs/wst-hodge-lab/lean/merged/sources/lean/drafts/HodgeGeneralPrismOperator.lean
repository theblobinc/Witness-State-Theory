import HodgeGeneralPrismGenerator

/-! Actual signed prism coproduct extension and positive-degree chain identity.
Degree zero and relative descent are separate. -/
namespace WST.Hodge.GeneralPrismOperator
open CategoryTheory Limits Convexity AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.GeneralPrismAffine WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismGenerator
open Finset
noncomputable section

def prismOp {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) (n : ℕ) :
    (absC X).X n ⟶ (absC Y).X (n+1) :=
  Sigma.desc (fun s : SingularSimplex X n => prismGen H s)

theorem absGen_prism {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) {n : ℕ} (s : SingularSimplex X n) :
    absGen s ≫ prismOp H n = prismGen H s := by
  unfold prismOp
  change (singularSet X).ιChainComplex s ≫ Sigma.desc (fun q : SingularSimplex X n => prismGen H q) = prismGen H s
  rw [SSet.ιChainComplex,Sigma.ι_comp_desc]

theorem prismGen_boundary {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) {n : ℕ}
    (s : SingularSimplex X (n+1)) :
    prismGen H s ≫ (absC Y).d (n+2) (n+1) =
      ∑ k : Fin (n+2), ∑ i : Fin (n+3), faceTerm H s k i := by
  unfold prismGen
  rw [Preadditive.sum_comp]
  apply sum_congr rfl
  intro k hk
  rw [Preadditive.zsmul_comp,absGen_boundary,Finset.smul_sum]
  apply sum_congr rfl
  intro i hi
  unfold faceTerm
  rw [pow_add,mul_zsmul]

theorem boundary_prismGen {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) {n : ℕ}
    (s : SingularSimplex X (n+1)) :
    (absGen s ≫ (absC X).d (n+1) n) ≫ prismOp H n =
      ∑ i : Fin (n+2), ∑ k : Fin (n+1), sideTerm H s i k := by
  rw [absGen_boundary,Preadditive.sum_comp]
  apply sum_congr rfl
  intro i hi
  rw [Preadditive.zsmul_comp,absGen_prism]
  unfold prismGen
  rw [Finset.smul_sum]
  apply sum_congr rfl
  intro k hk
  unfold sideTerm
  rw [pow_add,mul_zsmul]

theorem prism_chain_identity {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) (n : ℕ) :
    prismOp H (n+1) ≫ (absC Y).d (n+2) (n+1) +
      (absC X).d (n+1) n ≫ prismOp H n =
      (singularF.map (endpoint H time1)).f (n+1) - (singularF.map (endpoint H time0)).f (n+1) := by
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ (prismOp H (n+1) ≫ (absC Y).d (n+2) (n+1) + (absC X).d (n+1) n ≫ prismOp H n) =
    absGen s ≫ (((singularF.map (endpoint H time1)).f (n+1)) - ((singularF.map (endpoint H time0)).f (n+1)))
  simp only [Preadditive.comp_add,Preadditive.comp_sub,← Category.assoc]
  rw [absGen_prism,prismGen_boundary,boundary_prismGen,absGen_map,absGen_map]
  exact actual_signed_faces H s

#print axioms absGen_prism
#print axioms prismGen_boundary
#print axioms boundary_prismGen
#print axioms prism_chain_identity
end
end WST.Hodge.GeneralPrismOperator
