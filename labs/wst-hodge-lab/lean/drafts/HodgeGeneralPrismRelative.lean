import HodgeGeneralPrismSupport
import HodgeRelativePairMap

/-! Actual arbitrary homotopy preserving a marked subspace induces
a prism on the actual relative chain quotient: support, naturality,
degreewise quotient descent. -/
namespace WST.Hodge.GeneralPrismRelative
open CategoryTheory Limits AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.RelativePairMap WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.GeneralPrismAffine WST.Hodge.GeneralPrismFaces
open WST.Hodge.GeneralPrismGenerator WST.Hodge.GeneralPrismOperator
open WST.Hodge.GeneralPrismHomotopy WST.Hodge.GeneralPrismSupport
open Set Finset
noncomputable section

variable {X Y : TopCat.{0}} {A : Set X} {B : Set Y}
variable (H : C(Δ 1 × X,Y))
variable (h : ∀ (t : Δ 1) (x : X), x ∈ A → H (t,x) ∈ B)

local instance relModule' (T : TopCat.{0}) (S : Set T) (n : ℕ) :
    Module ℤ (relChains T S n) := Submodule.Quotient.module (imageSub T S n)

def relativePrismDegree (n : ℕ) : relChains X A n →ₗ[ℤ] relChains Y B (n+1) :=
  (imageSub X A n).mapQ (imageSub Y B (n+1)) (prismOp H n).hom
    (prism_image_preserved H h n)

theorem relativePrism_mkQ (n : ℕ) (x : (absC X).X n) :
    relativePrismDegree H h n ((imageSub X A n).mkQ x) =
      (imageSub Y B (n+1)).mkQ (prismOp H n x) := rfl

def relativePrismOp (n : ℕ) : (relativeComplex X A).X n ⟶ (relativeComplex Y B).X (n+1) :=
  ModuleCat.ofHom (relativePrismDegree H h n)

def endpointPair (t : Δ 1) : PairMap X A Y B :=
  ⟨endpoint H t,fun x hx => h t x hx⟩

theorem relative_prism_chain_identity (n : ℕ) :
    relativePrismOp H h (n+1) ≫ (relativeComplex Y B).d (n+2) (n+1) +
    (relativeComplex X A).d (n+1) n ≫ relativePrismOp H h n =
    (relativeChainMap (endpointPair H h time1)).f (n+1) -
    (relativeChainMap (endpointPair H h time0)).f (n+1) := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (imageSub X A (n+1)).mkQ_surjective z
  change relD Y B (n+2) (n+1) (relativePrismDegree H h (n+1) ((imageSub X A (n+1)).mkQ x)) +
    relativePrismDegree H h n (relD X A (n+1) n ((imageSub X A (n+1)).mkQ x)) =
    relativeMapDegree (endpointPair H h time1) (n+1) ((imageSub X A (n+1)).mkQ x) -
    relativeMapDegree (endpointPair H h time0) (n+1) ((imageSub X A (n+1)).mkQ x)
  rw [relativePrism_mkQ,relD_mkQ,relD_mkQ,relativePrism_mkQ,relativeMap_mkQ,relativeMap_mkQ,
    ← map_add,← map_sub]
  exact congrArg ((imageSub Y B (n+1)).mkQ)
    (congrArg (fun f : (absC X).X (n+1) ⟶ (absC Y).X (n+1) => f x) (prism_chain_identity H n))

theorem relative_prism_chain_zero :
    relativePrismOp H h 0 ≫ (relativeComplex Y B).d 1 0 =
      (relativeChainMap (endpointPair H h time1)).f 0 -
      (relativeChainMap (endpointPair H h time0)).f 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (imageSub X A 0).mkQ_surjective z
  change relD Y B 1 0 (relativePrismDegree H h 0 ((imageSub X A 0).mkQ x)) =
    relativeMapDegree (endpointPair H h time1) 0 ((imageSub X A 0).mkQ x) -
    relativeMapDegree (endpointPair H h time0) 0 ((imageSub X A 0).mkQ x)
  rw [relativePrism_mkQ,relD_mkQ,relativeMap_mkQ,relativeMap_mkQ,← map_sub]
  exact congrArg ((imageSub Y B 0).mkQ)
    (congrArg (fun f : (absC X).X 0 ⟶ (absC Y).X 0 => f x) (prism_chain_zero H))

def relativePrismComponent (i j : ℕ) : (relativeComplex X A).X i ⟶ (relativeComplex Y B).X j :=
  if e : i+1=j then relativePrismOp H h i ≫ eqToHom (congrArg (relativeComplex Y B).X e) else 0

theorem relativePrismComponent_succ (i : ℕ) :
    relativePrismComponent H h i (i+1) = relativePrismOp H h i := by
  simp [relativePrismComponent]

def actualRelativeHomotopy :
    Homotopy (relativeChainMap (endpointPair H h time1)) (relativeChainMap (endpointPair H h time0)) where
  hom := relativePrismComponent H h
  zero i j hj := by
    change ¬ i+1 = j at hj
    simp [relativePrismComponent,hj]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,relativePrismComponent_succ,zero_add]
      exact sub_eq_iff_eq_add.mp (relative_prism_chain_zero H h).symm
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex,
        relativePrismComponent_succ,relativePrismComponent_succ]
      simpa only [add_comm ((relativeComplex X A).d (n+1) n ≫ relativePrismOp H h n)]
        using sub_eq_iff_eq_add.mp (relative_prism_chain_identity H h n).symm

#print axioms relativePrism_mkQ
#print axioms relative_prism_chain_identity
#print axioms relative_prism_chain_zero
#print axioms actualRelativeHomotopy
end
end WST.Hodge.GeneralPrismRelative
