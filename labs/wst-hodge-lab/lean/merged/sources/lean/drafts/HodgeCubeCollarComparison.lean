import HodgeCubeCollarCycle

/-! Actual comparison from the coordinate-collar sum quotient to the
genuine topological pair quotient by all singular chains in the collar
union. Includes genuine openness, canonical degreewise quotient map,
actual chain map and its action on the ordered cube homology class.

Degreewise surjectivity is NOT homology surjectivity or quasi-isomorphism.
Finite-family small-chain comparison and the transfer of a dual
functional, local rank one, Thom and duality remain separate. -/

namespace WST.Hodge.CubeCollarComparison
open CategoryTheory Limits AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativeSimplexCycle WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeSignedFaces WST.Hodge.CubeCollarCycle
noncomputable section

def collarUnion (d : ℕ) (ε : ℝ) : Set (cubeTop d) :=
  ⋃ i : Fin d, plusCollar ε i ∪ minusCollar ε i

theorem plusCollar_open {d : ℕ} (ε : ℝ) (i : Fin d) : IsOpen (plusCollar ε i) := by
  change IsOpen {x : Cube d | 1 - ε < (x i).weights 1}
  have h : Continuous (fun x : Cube d => (x i).weights 1) := by fun_prop
  exact isOpen_lt continuous_const h

theorem minusCollar_open {d : ℕ} (ε : ℝ) (i : Fin d) : IsOpen (minusCollar ε i) := by
  change IsOpen {x : Cube d | (x i).weights 1 < ε}
  have h : Continuous (fun x : Cube d => (x i).weights 1) := by fun_prop
  exact isOpen_lt h continuous_const

theorem collarUnion_open (d : ℕ) (ε : ℝ) : IsOpen (collarUnion d ε) := by
  unfold collarUnion
  exact isOpen_iUnion fun i => (plusCollar_open ε i).union (minusCollar_open ε i)

theorem plusCollar_subset_union {d : ℕ} (ε : ℝ) (i : Fin d) :
    plusCollar ε i ⊆ collarUnion d ε := by
  intro x hx
  exact Set.mem_iUnion.mpr ⟨i,Or.inl hx⟩

theorem minusCollar_subset_union {d : ℕ} (ε : ℝ) (i : Fin d) :
    minusCollar ε i ⊆ collarUnion d ε := by
  intro x hx
  exact Set.mem_iUnion.mpr ⟨i,Or.inr hx⟩

theorem collarDenom_le_pairImage (d : ℕ) (ε : ℝ) (n : ℕ) :
    collarDenom d ε n ≤ imageSub (cubeTop d) (collarUnion d ε) n := by
  unfold collarDenom
  apply iSup_le
  intro i
  apply sup_le
  · exact nestedImages (cubeTop d) (plusCollar ε i) (collarUnion d ε)
      (plusCollar_subset_union ε i) n
  · exact nestedImages (cubeTop d) (minusCollar ε i) (collarUnion d ε)
      (minusCollar_subset_union ε i) n

local instance collarModule (d : ℕ) (ε : ℝ) (n : ℕ) : Module ℤ (collarChains d ε n) :=
  Submodule.Quotient.module (collarDenom d ε n)

local instance pairModule (d : ℕ) (ε : ℝ) (n : ℕ) :
    Module ℤ (relChains (cubeTop d) (collarUnion d ε) n) :=
  Submodule.Quotient.module (imageSub (cubeTop d) (collarUnion d ε) n)

def comparisonDegree (d : ℕ) (ε : ℝ) (n : ℕ) :
    collarChains d ε n →ₗ[ℤ] relChains (cubeTop d) (collarUnion d ε) n :=
  (collarDenom d ε n).mapQ (imageSub (cubeTop d) (collarUnion d ε) n) LinearMap.id
    (fun x hx => collarDenom_le_pairImage d ε n hx)

theorem comparisonDegree_mkQ (d : ℕ) (ε : ℝ) (n : ℕ) (x : (absC (cubeTop d)).X n) :
    comparisonDegree d ε n ((collarDenom d ε n).mkQ x) =
      (imageSub (cubeTop d) (collarUnion d ε) n).mkQ x := rfl

theorem comparisonDegree_surjective (d : ℕ) (ε : ℝ) (n : ℕ) :
    Function.Surjective (comparisonDegree d ε n) := by
  intro z
  obtain ⟨x,rfl⟩ := (imageSub (cubeTop d) (collarUnion d ε) n).mkQ_surjective z
  exact ⟨(collarDenom d ε n).mkQ x,comparisonDegree_mkQ d ε n x⟩

theorem comparisonDegree_comm (d : ℕ) (ε : ℝ) (i j : ℕ) (x : collarChains d ε i) :
    relD (cubeTop d) (collarUnion d ε) i j (comparisonDegree d ε i x) =
      comparisonDegree d ε j (collarD d ε i j x) := by
  obtain ⟨a,rfl⟩ := (collarDenom d ε i).mkQ_surjective x
  rw [comparisonDegree_mkQ,relD_mkQ,collarD_mkQ,comparisonDegree_mkQ]

def comparisonChains (d : ℕ) (ε : ℝ) :
    collarComplex d ε ⟶ relativeComplex (cubeTop d) (collarUnion d ε) where
  f n := ModuleCat.ofHom (comparisonDegree d ε n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact comparisonDegree_comm d ε i j x

theorem comparisonProjection_natural (d : ℕ) (ε : ℝ) (n : ℕ) :
    (collarProjection d ε).f n ≫ (comparisonChains d ε).f n =
      (projectionChains (cubeTop d) (collarUnion d ε)).f n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  exact comparisonDegree_mkQ d ε n x

theorem comparisonProjection_chain (d : ℕ) (ε : ℝ) :
    collarProjection d ε ≫ comparisonChains d ε =
      projectionChains (cubeTop d) (collarUnion d ε) := by
  apply HomologicalComplex.hom_f_injective
  funext n
  exact comparisonProjection_natural d ε n

def cubePairGenerator (n : ℕ) (ε : ℝ) :
    Coeff ⟶ (relativeComplex (cubeTop (n+1)) (collarUnion (n+1) ε)).X (n+1) :=
  cubeChainMap (n+1) ≫ (projectionChains (cubeTop (n+1)) (collarUnion (n+1) ε)).f (n+1)

theorem cubePairGenerator_natural (n : ℕ) (ε : ℝ) :
    cubeCollarGenerator n ε ≫ (comparisonChains (n+1) ε).f (n+1) =
      cubePairGenerator n ε := by
  unfold cubeCollarGenerator cubePairGenerator
  rw [Category.assoc,comparisonProjection_natural]

theorem cubePairGenerator_cycle (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    cubePairGenerator n ε ≫ (relativeComplex (cubeTop (n+1)) (collarUnion (n+1) ε)).d (n+1) n = 0 := by
  rw [← cubePairGenerator_natural,Category.assoc,(comparisonChains (n+1) ε).comm (n+1) n,
    ← Category.assoc,cubeCollarGenerator_cycle n ε hε]
  simp

def pairCycleLift (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    Coeff ⟶ (relativeComplex (cubeTop (n+1)) (collarUnion (n+1) ε)).cycles (n+1) :=
  (relativeComplex (cubeTop (n+1)) (collarUnion (n+1) ε)).liftCycles'
    (cubePairGenerator n ε) n (by rfl) (cubePairGenerator_cycle n ε hε)

def collarCycleLift (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    Coeff ⟶ (collarComplex (n+1) ε).cycles (n+1) :=
  (collarComplex (n+1) ε).liftCycles' (cubeCollarGenerator n ε) n (by rfl)
    (cubeCollarGenerator_cycle n ε hε)

theorem collarCycleLift_beta (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    collarCycleLift n ε hε ≫ (collarComplex (n+1) ε).iCycles (n+1) =
      cubeCollarGenerator n ε := by
  unfold collarCycleLift
  apply HomologicalComplex.liftCycles_i

theorem cubeCycleLift_natural (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    collarCycleLift n ε hε ≫ HomologicalComplex.cyclesMap (comparisonChains (n+1) ε) (n+1) =
      pairCycleLift n ε hε := by
  apply (cancel_mono ((relativeComplex (cubeTop (n+1)) (collarUnion (n+1) ε)).iCycles (n+1))).mp
  rw [Category.assoc,HomologicalComplex.cyclesMap_i,← Category.assoc,
    collarCycleLift_beta n ε hε,cubePairGenerator_natural]
  symm
  unfold pairCycleLift
  apply HomologicalComplex.liftCycles_i

def cubePairClassMap (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    Coeff ⟶ relativeHomology (cubeTop (n+1)) (collarUnion (n+1) ε) (n+1) :=
  pairCycleLift n ε hε ≫ (relativeComplex (cubeTop (n+1)) (collarUnion (n+1) ε)).homologyπ (n+1)

def cubePairClass (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    relativeHomology (cubeTop (n+1)) (collarUnion (n+1) ε) (n+1) :=
  cubePairClassMap n ε hε 1

theorem cubePairClassMap_natural (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    cubeCollarClassMap n ε hε ≫ HomologicalComplex.homologyMap (comparisonChains (n+1) ε) (n+1) =
      cubePairClassMap n ε hε := by
  change (collarCycleLift n ε hε ≫ (collarComplex (n+1) ε).homologyπ (n+1)) ≫
    HomologicalComplex.homologyMap (comparisonChains (n+1) ε) (n+1) = _
  rw [Category.assoc,HomologicalComplex.homologyπ_naturality,← Category.assoc,
    cubeCycleLift_natural]
  rfl

theorem cubePairClass_natural (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    HomologicalComplex.homologyMap (comparisonChains (n+1) ε) (n+1) (cubeCollarClass n ε hε) =
      cubePairClass n ε hε :=
  congrArg (fun f : Coeff ⟶ relativeHomology (cubeTop (n+1)) (collarUnion (n+1) ε) (n+1) =>
    f 1) (cubePairClassMap_natural n ε hε)

#print axioms plusCollar_open
#print axioms minusCollar_open
#print axioms collarUnion_open
#print axioms collarDenom_le_pairImage
#print axioms comparisonDegree_mkQ
#print axioms comparisonDegree_surjective
#print axioms comparisonDegree_comm
#print axioms comparisonChains
#print axioms comparisonProjection_chain
#print axioms cubePairGenerator_natural
#print axioms cubePairGenerator_cycle
#print axioms cubeCycleLift_natural
#print axioms cubePairClassMap_natural
#print axioms cubePairClass_natural
end
end WST.Hodge.CubeCollarComparison
