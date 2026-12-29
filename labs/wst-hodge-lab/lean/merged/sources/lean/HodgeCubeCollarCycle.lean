import HodgeCubeSignedFaces

/-! Draft: actual finite family of coordinate-collar subspaces in the
real product cube, actual chain-image denominator, quotient chain
complex and ordered signed cube relative cycle. The denominator is a
SUM of included coordinate-collar chain groups, NOT all chains in the
union. Transferring the class to genuine pair relative homology and
proving integral evaluation or rank one remain independent. -/

namespace WST.Hodge.CubeCollarCycle
open CategoryTheory Limits AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativeSimplexCycle WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeSignedFaces
noncomputable section

def plusCollar {d : ℕ} (ε : ℝ) (i : Fin d) : Set (cubeTop d) :=
  {x | 1 - ε < (x i).weights 1}
def minusCollar {d : ℕ} (ε : ℝ) (i : Fin d) : Set (cubeTop d) :=
  {x | (x i).weights 1 < ε}

theorem plusFace_subset_collar {d : ℕ} (ε : ℝ) (hε : 0 < ε) (i : Fin d) :
    plusFace i ⊆ plusCollar ε i := by
  intro x hx
  change x i = v1 at hx
  change 1 - ε < (x i).weights 1
  rw [hx]
  simpa [v1] using sub_lt_self (1 : ℝ) hε

theorem minusFace_subset_collar {d : ℕ} (ε : ℝ) (hε : 0 < ε) (i : Fin d) :
    minusFace i ⊆ minusCollar ε i := by
  intro x hx
  change x i = v0 at hx
  change (x i).weights 1 < ε
  rw [hx]
  simpa [v0] using hε

def collarDenom (d : ℕ) (ε : ℝ) (n : ℕ) : Submodule ℤ ((absC (cubeTop d)).X n) :=
  ⨆ i : Fin d, imageSub (cubeTop d) (plusCollar ε i) n ⊔
    imageSub (cubeTop d) (minusCollar ε i) n

theorem plus_le_denom (d : ℕ) (ε : ℝ) (n : ℕ) (i : Fin d) :
    imageSub (cubeTop d) (plusCollar ε i) n ≤ collarDenom d ε n :=
  le_trans le_sup_left (le_iSup (fun j : Fin d =>
    imageSub (cubeTop d) (plusCollar ε j) n ⊔ imageSub (cubeTop d) (minusCollar ε j) n) i)

theorem minus_le_denom (d : ℕ) (ε : ℝ) (n : ℕ) (i : Fin d) :
    imageSub (cubeTop d) (minusCollar ε i) n ≤ collarDenom d ε n :=
  le_trans le_sup_right (le_iSup (fun j : Fin d =>
    imageSub (cubeTop d) (plusCollar ε j) n ⊔ imageSub (cubeTop d) (minusCollar ε j) n) i)

theorem collarDenom_preserved (d : ℕ) (ε : ℝ) (n m : ℕ) :
    collarDenom d ε n ≤ (collarDenom d ε m).comap ((absC (cubeTop d)).d n m).hom := by
  unfold collarDenom
  refine iSup_le fun i => sup_le ?_ ?_
  · intro x hx
    exact plus_le_denom d ε m i (image_preserved (cubeTop d) (plusCollar ε i) n m hx)
  · intro x hx
    exact minus_le_denom d ε m i (image_preserved (cubeTop d) (minusCollar ε i) n m hx)

abbrev collarChains (d : ℕ) (ε : ℝ) (n : ℕ) :=
  (absC (cubeTop d)).X n ⧸ collarDenom d ε n

local instance collarModule (d : ℕ) (ε : ℝ) (n : ℕ) : Module ℤ (collarChains d ε n) :=
  Submodule.Quotient.module (collarDenom d ε n)

def collarD (d : ℕ) (ε : ℝ) (n m : ℕ) :
    collarChains d ε n →ₗ[ℤ] collarChains d ε m :=
  (collarDenom d ε n).mapQ (collarDenom d ε m) ((absC (cubeTop d)).d n m).hom
    (collarDenom_preserved d ε n m)

theorem collarD_mkQ (d : ℕ) (ε : ℝ) (n m : ℕ) (x : (absC (cubeTop d)).X n) :
    collarD d ε n m ((collarDenom d ε n).mkQ x) =
      (collarDenom d ε m).mkQ ((absC (cubeTop d)).d n m x) := rfl

theorem collarD_squared (d : ℕ) (ε : ℝ) (i j k : ℕ) (z : collarChains d ε i) :
    collarD d ε j k (collarD d ε i j z) = 0 := by
  obtain ⟨x,rfl⟩ := (collarDenom d ε i).mkQ_surjective z
  rw [collarD_mkQ,collarD_mkQ]
  have h : (absC (cubeTop d)).d j k ((absC (cubeTop d)).d i j x) = 0 :=
    congrArg (fun f : (absC (cubeTop d)).X i ⟶ (absC (cubeTop d)).X k => f x)
      ((absC (cubeTop d)).d_comp_d i j k)
  rw [h,map_zero]

theorem collarD_shape (d : ℕ) (ε : ℝ) (i j : ℕ) (h : ¬ (ComplexShape.down ℕ).Rel i j) :
    collarD d ε i j = 0 := by
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (collarDenom d ε i).mkQ_surjective z
  rw [collarD_mkQ,(absC (cubeTop d)).shape i j h]
  simp

def collarComplex (d : ℕ) (ε : ℝ) : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X n := ModuleCat.of ℤ (collarChains d ε n)
  d i j := ModuleCat.ofHom (collarD d ε i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    exact collarD_shape d ε i j h
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact collarD_squared d ε i j k z

def collarProjection (d : ℕ) (ε : ℝ) : absC (cubeTop d) ⟶ collarComplex d ε where
  f n := ModuleCat.ofHom (collarDenom d ε n).mkQ
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    exact collarD_mkQ d ε i j x

theorem plusFace_projection_zero (d : ℕ) (ε : ℝ) (hε : 0 < ε) (n : ℕ) (i : Fin d) :
    inc (cubeTop d) (plusFace i) n ≫ (collarProjection d ε).f n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change (collarDenom d ε n).mkQ (inc (cubeTop d) (plusFace i) n x) = 0
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
  exact plus_le_denom d ε n i (nestedImages (cubeTop d) (plusFace i) (plusCollar ε i)
    (plusFace_subset_collar ε hε i) n ⟨x,rfl⟩)

theorem minusFace_projection_zero (d : ℕ) (ε : ℝ) (hε : 0 < ε) (n : ℕ) (i : Fin d) :
    inc (cubeTop d) (minusFace i) n ≫ (collarProjection d ε).f n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change (collarDenom d ε n).mkQ (inc (cubeTop d) (minusFace i) n x) = 0
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
  exact minus_le_denom d ε n i (nestedImages (cubeTop d) (minusFace i) (minusCollar ε i)
    (minusFace_subset_collar ε hε i) n ⟨x,rfl⟩)

theorem projected_signed_face_zero (n : ℕ) (ε : ℝ) (hε : 0 < ε) (j : Fin (n+2)) :
    signedFaceSum j ≫ (collarProjection (n+1) ε).f n = 0 := by
  classical
  by_cases h0 : j = 0
  · subst j
    rw [signedFaceSum,Preadditive.sum_comp]
    apply Finset.sum_eq_zero
    intro σ _
    rw [Preadditive.zsmul_comp,initial_chain_factor,Category.assoc,
      plusFace_projection_zero (n+1) ε hε n (σ 0)]
    simp
  by_cases hlast : j = Fin.last (n+1)
  · subst j
    rw [signedFaceSum,Preadditive.sum_comp]
    apply Finset.sum_eq_zero
    intro σ _
    rw [Preadditive.zsmul_comp,final_chain_factor,Category.assoc,
      minusFace_projection_zero (n+1) ε hε n (σ (Fin.last n))]
    simp
  have hz : j.val ≠ 0 := fun h => h0 (Fin.ext h)
  have he : j.val ≠ n+1 := fun h => hlast (Fin.ext h)
  have hb := j.isLt
  rw [interior_signed_face_zero j (by omega) (by omega),zero_comp]

theorem projected_cube_boundary_zero (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    cubeChainMap (n+1) ≫ (absC (cubeTop (n+1))).d (n+1) n ≫
      (collarProjection (n+1) ε).f n = 0 := by
  rw [← Category.assoc,cubeChain_boundary,Preadditive.sum_comp]
  apply Finset.sum_eq_zero
  intro j _
  rw [Preadditive.zsmul_comp,projected_signed_face_zero n ε hε j,zsmul_zero]

def cubeCollarGenerator (n : ℕ) (ε : ℝ) : Coeff ⟶ (collarComplex (n+1) ε).X (n+1) :=
  cubeChainMap (n+1) ≫ (collarProjection (n+1) ε).f (n+1)

theorem cubeCollarGenerator_cycle (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    cubeCollarGenerator n ε ≫ (collarComplex (n+1) ε).d (n+1) n = 0 := by
  unfold cubeCollarGenerator
  rw [Category.assoc,(collarProjection (n+1) ε).comm (n+1) n]
  exact projected_cube_boundary_zero n ε hε

def cubeCollarClassMap (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    Coeff ⟶ (collarComplex (n+1) ε).homology (n+1) :=
  (collarComplex (n+1) ε).liftCycles' (cubeCollarGenerator n ε) n (by rfl)
    (cubeCollarGenerator_cycle n ε hε) ≫ (collarComplex (n+1) ε).homologyπ (n+1)

def cubeCollarClass (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    (collarComplex (n+1) ε).homology (n+1) :=
  cubeCollarClassMap n ε hε 1

#print axioms plusFace_subset_collar
#print axioms minusFace_subset_collar
#print axioms collarDenom_preserved
#print axioms collarD_squared
#print axioms collarComplex
#print axioms collarProjection
#print axioms plusFace_projection_zero
#print axioms minusFace_projection_zero
#print axioms projected_signed_face_zero
#print axioms projected_cube_boundary_zero
#print axioms cubeCollarGenerator_cycle
#print axioms cubeCollarClass
end
end WST.Hodge.CubeCollarCycle
