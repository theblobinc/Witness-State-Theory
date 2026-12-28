import HodgeIntervalBoundary

/-! Explicit actual relative interval connecting map, without the
categorical short-exact homology-sequence dependency. The boundary of
the interval has zero singular d₁₀. Thus ambient boundary followed by
the actual degreewise boundary-subspace retraction descends through
the relative quotient and kills incoming boundaries. On actual cycles,
it is the unique boundary lift in the subspace, and its actual H₀
class is the connecting class.

The class of the actual identity interval maps to the qualified primitive
ordered boundary generator [v₁]-[v₀]. The connecting map surjects onto
the actual reduced H₀ augmentation kernel, and a split integral functional
on relative H₁ evaluates to +1 on the identity interval class. This proves
nonzero and primitive in the split-evaluation sense, NOT that the entire
relative H₁ is cyclic: injectivity still requires ambient acyclicity. -/

namespace WST.Hodge.RelativeIntervalConnecting
open CategoryTheory Limits AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativeSimplexCycle
open WST.Hodge.IntervalBoundary
noncomputable section

abbrev T := simplexTop 1
abbrev A := boundary 1
abbrev K := relativeComplex T A

local instance relativeModule (n : ℕ) : Module ℤ (relChains T A n) :=
  Submodule.Quotient.module (imageSub T A n)

-- The actual degree-zero ambient augmentation: all actual singular
-- zero-simplex coproduct generators go to the unit coefficient.
def ambientAug (X : TopCat.{0}) : (absC X).X 0 ⟶ Coeff :=
  Sigma.desc (fun _ : SingularSimplex X 0 => 𝟙 Coeff)

theorem ambientAug_gen (X : TopCat.{0}) (s : SingularSimplex X 0) :
    absGen s ≫ ambientAug X = 𝟙 _ := by
  change (singularSet X).ιChainComplex s ≫
    Sigma.desc (fun _ : SingularSimplex X 0 => 𝟙 Coeff) = 𝟙 _
  rw [SSet.ιChainComplex,Sigma.ι_comp_desc]

theorem boundaryAug_gen (s : SingularSimplex BTop 0) :
    absGen s ≫ ModuleCat.ofHom augmentation = 𝟙 _ := by
  obtain ⟨i,rfl⟩ := vertexSimplex_surjective s
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro a
  change coeffAt 0 (absGen (vertexSimplex i) a) +
    coeffAt 1 (absGen (vertexSimplex i) a) = a
  rw [coeffAt_on_gen,coeffAt_on_gen]
  rcases finTwo_cases i with rfl | rfl <;> simp

theorem augmentation_inclusion :
    inc T A 0 ≫ ambientAug T = ModuleCat.ofHom augmentation := by
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ inc T A 0 ≫ ambientAug T =
    absGen s ≫ ModuleCat.ofHom augmentation
  rw [← Category.assoc]
  change (absGen s ≫ (singularF.map (inclusion T A)).f 0) ≫ ambientAug T = _
  rw [absGen_map,ambientAug_gen,boundaryAug_gen]

theorem ambientAug_boundary_zero :
    (absC T).d 1 0 ≫ ambientAug T = 0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ (absC T).d 1 0 ≫ ambientAug T = absGen s ≫ 0
  rw [← Category.assoc,absGen_boundary,Preadditive.sum_comp,Fin.sum_univ_two]
  simp [Preadditive.zsmul_comp,ambientAug_gen]

-- No choice of a general relative representative is needed: since
-- d₁₀ on the actual boundary is zero, r₀ d₁₀ already kills its image.
def ambientBoundaryToA : (absC T).X 1 ⟶ C0 :=
  (absC T).d 1 0 ≫ actualRetraction T A 0

theorem ambientBoundaryToA_kills_A : inc T A 1 ≫ ambientBoundaryToA = 0 := by
  unfold ambientBoundaryToA
  rw [← Category.assoc,(inclusionChains T A).comm 1 0]
  simp [boundary_d10_zero]

theorem ambientBoundaryToA_ker :
    imageSub T A 1 ≤ LinearMap.ker ambientBoundaryToA.hom := by
  rintro x ⟨a,rfl⟩
  exact LinearMap.mem_ker.mpr
    (congrArg (fun f : (subC T A).X 1 ⟶ C0 => f a) ambientBoundaryToA_kills_A)

noncomputable def relativeBoundaryToA : K.X 1 ⟶ C0 :=
  ModuleCat.ofHom ((imageSub T A 1).liftQ ambientBoundaryToA.hom ambientBoundaryToA_ker)

theorem relativeBoundaryToA_mkQ (x : (absC T).X 1) :
    relativeBoundaryToA ((imageSub T A 1).mkQ x) = ambientBoundaryToA x :=
  Submodule.liftQ_apply (imageSub T A 1) ambientBoundaryToA.hom x

theorem relativeBoundaryToA_d21_zero : K.d 2 1 ≫ relativeBoundaryToA = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (imageSub T A 2).mkQ_surjective z
  change relativeBoundaryToA (relD T A 2 1 ((imageSub T A 2).mkQ x)) = 0
  rw [relD_mkQ,relativeBoundaryToA_mkQ]
  change actualRetraction T A 0 ((absC T).d 1 0 ((absC T).d 2 1 x)) = 0
  have h : (absC T).d 1 0 ((absC T).d 2 1 x) = 0 :=
    congrArg (fun f : (absC T).X 2 ⟶ (absC T).X 0 => f x) ((absC T).d_comp_d 2 1 0)
  rw [h]
  simp

-- The actual relative cycles map to actual boundary H₀ by the lifted
-- boundary chain. It annihilates relative boundaries.
noncomputable def cycleBoundaryClass : K.cycles 1 ⟶ H0Boundary :=
  K.iCycles 1 ≫ relativeBoundaryToA ≫ chainH0Iso.hom

theorem cycleBoundaryClass_kills : K.toCycles 2 1 ≫ cycleBoundaryClass = 0 := by
  unfold cycleBoundaryClass
  rw [← Category.assoc,HomologicalComplex.toCycles_i,← Category.assoc,
    relativeBoundaryToA_d21_zero,zero_comp]

private theorem prev1 : (ComplexShape.down ℕ).prev 1 = 2 :=
  (ComplexShape.down ℕ).prev_eq' (show (ComplexShape.down ℕ).Rel 2 1 from rfl)

noncomputable def connectingData :
    {f : K.homology 1 ⟶ H0Boundary // K.homologyπ 1 ≫ f = cycleBoundaryClass} :=
  CokernelCofork.IsColimit.desc' (K.homologyIsCokernel 2 1 prev1)
    cycleBoundaryClass cycleBoundaryClass_kills

noncomputable def relativeIntervalConnecting : K.homology 1 ⟶ H0Boundary :=
  connectingData.val

theorem connecting_beta :
    K.homologyπ 1 ≫ relativeIntervalConnecting = cycleBoundaryClass :=
  connectingData.property

-- For a genuine relative cycle x, its ambient differential is in the
-- subspace image. The actual retraction recovers exactly that boundary.
theorem inclusion_retraction_fixes (n : ℕ) (x : (absC T).X n)
    (hx : x ∈ imageSub T A n) :
    inc T A n (actualRetraction T A n x) = x := by
  obtain ⟨a,rfl⟩ := hx
  have h : actualRetraction T A n (inc T A n a) = a :=
    congrArg (fun f : (subC T A).X n ⟶ (subC T A).X n => f a) (actualRetraction_spec T A n)
  rw [h]

theorem cycles_boundary_augmentation_zero (z : K.cycles 1) :
    augmentation (relativeBoundaryToA (K.iCycles 1 z)) = 0 := by
  let x : relChains T A 1 := K.iCycles 1 z
  obtain ⟨a,ha⟩ := (imageSub T A 1).mkQ_surjective x
  have hc : relD T A 1 0 x = 0 :=
    congrArg (fun f : K.cycles 1 ⟶ K.X 0 => f z) (K.iCycles_d 1 0)
  rw [← ha,relD_mkQ] at hc
  have hm : (absC T).d 1 0 a ∈ imageSub T A 0 := by
    rw [← Submodule.ker_mkQ (imageSub T A 0)]
    exact LinearMap.mem_ker.mpr hc
  change augmentation (relativeBoundaryToA x) = 0
  rw [← ha,relativeBoundaryToA_mkQ]
  change augmentation (actualRetraction T A 0 ((absC T).d 1 0 a)) = 0
  have hAug : augmentation (actualRetraction T A 0 ((absC T).d 1 0 a)) =
    ambientAug T (inc T A 0 (actualRetraction T A 0 ((absC T).d 1 0 a))) :=
    (congrArg (fun f : C0 ⟶ Coeff => f (actualRetraction T A 0 ((absC T).d 1 0 a)))
      augmentation_inclusion).symm
  rw [hAug,inclusion_retraction_fixes 0 _ hm]
  exact congrArg (fun f : (absC T).X 1 ⟶ Coeff => f a) ambientAug_boundary_zero

theorem connecting_augmentation_zero (x : K.homology 1) :
    augmentationH0 (relativeIntervalConnecting x) = 0 := by
  have hsurj : Function.Surjective (K.homologyπ 1) :=
    (ModuleCat.epi_iff_surjective _).mp inferInstance
  obtain ⟨z,rfl⟩ := hsurj x
  have h : relativeIntervalConnecting (K.homologyπ 1 z) =
      chainH0Iso.hom (relativeBoundaryToA (K.iCycles 1 z)) :=
    congrArg (fun f : K.cycles 1 ⟶ H0Boundary => f z) connecting_beta
  rw [h]
  change augmentation (chainH0Iso.inv (chainH0Iso.hom (relativeBoundaryToA (K.iCycles 1 z)))) = 0
  have hi : chainH0Iso.inv (chainH0Iso.hom (relativeBoundaryToA (K.iCycles 1 z))) =
      relativeBoundaryToA (K.iCycles 1 z) :=
    congrArg (fun f : C0 ⟶ C0 => f (relativeBoundaryToA (K.iCycles 1 z))) chainH0Iso.hom_inv_id
  rw [hi]
  exact cycles_boundary_augmentation_zero z

-- Actual identity boundary: the literal two-face chain v₁-v₀ pushed
-- along the boundary inclusion, with precisely the orientation signs.
theorem faceLift_push (j : Fin 2) :
    absGen (faceLiftSimplex 0 j) ≫ inc T A 0 =
      absGen ((singularSet T).δ j (identitySimplex 1)) := by
  rw [← faceLift_projects]
  exact absGen_map (inclusion T A) 0 (faceLiftSimplex 0 j)

theorem ambient_identity_boundary :
    (absC T).d 1 0 (absGen (identitySimplex 1) (1 : ℤ)) =
      inc T A 0 orderedBoundary := by
  have h := absGen_boundary 0 (identitySimplex 1)
  rw [Fin.sum_univ_two] at h
  simp at h
  rw [← faceLift_push 0,← faceLift_push 1] at h
  have hv := congrArg (fun f : Coeff ⟶ (absC T).X 0 => f 1) h
  simpa [orderedBoundary,sub_eq_add_neg] using hv

theorem relativeInterval_connects_ordered :
    relativeIntervalConnecting (relativeSimplexClass 0) = orderedBoundaryClass := by
  have h : relativeSimplexClassMap 0 ≫ relativeIntervalConnecting =
    relativeSimplexGenerator 0 ≫ relativeBoundaryToA ≫ chainH0Iso.hom := by
    unfold relativeSimplexClassMap
    rw [Category.assoc,connecting_beta,cycleBoundaryClass,← Category.assoc,relativeSimplexCycleLift_beta]
  have hv : relativeIntervalConnecting (relativeSimplexClass 0) =
      chainH0Iso.hom (relativeBoundaryToA (relativeSimplexGenerator 0 1)) :=
    congrArg (fun f : Coeff ⟶ H0Boundary => f 1) h
  rw [hv]
  change chainH0Iso.hom
    (relativeBoundaryToA ((imageSub T A 1).mkQ (absGen (identitySimplex 1) 1))) =
      chainH0Iso.hom orderedBoundary
  rw [relativeBoundaryToA_mkQ]
  change chainH0Iso.hom (actualRetraction T A 0 ((absC T).d 1 0 (absGen (identitySimplex 1) 1))) =
      chainH0Iso.hom orderedBoundary
  rw [ambient_identity_boundary]
  exact congrArg (fun x : C0 => chainH0Iso.hom x)
    (congrArg (fun f : C0 ⟶ C0 => f orderedBoundary) (actualRetraction_spec T A 0))

local instance reducedModule : Module ℤ (LinearMap.ker augmentationH0) :=
  (LinearMap.ker augmentationH0).module

noncomputable def connectingToReduced : K.homology 1 →ₗ[ℤ] LinearMap.ker augmentationH0 :=
  relativeIntervalConnecting.hom.codRestrict (LinearMap.ker augmentationH0)
    (fun x => LinearMap.mem_ker.mpr (connecting_augmentation_zero x))

theorem connectingToReduced_surjective : Function.Surjective connectingToReduced := by
  intro z
  obtain ⟨k,hk⟩ := reducedH0_generator z.val (LinearMap.mem_ker.mp z.property)
  refine ⟨k • relativeSimplexClass 0,?_⟩
  apply Subtype.ext
  change relativeIntervalConnecting (k • relativeSimplexClass 0) = z.val
  rw [map_zsmul,relativeInterval_connects_ordered]
  exact hk.symm

-- Explicit integral functional making the actual relative interval class
-- a split primitive element; this does NOT say its kernel is zero.
noncomputable def relativeOrientationEval : K.homology 1 →ₗ[ℤ] ℤ :=
  (LinearMap.snd ℤ ℤ ℤ).comp
    (encode0.comp (chainH0Iso.inv.hom.comp relativeIntervalConnecting.hom))

theorem relativeOrientationEval_identity :
    relativeOrientationEval (relativeSimplexClass 0) = 1 := by
  change (encode0 (chainH0Iso.inv (relativeIntervalConnecting (relativeSimplexClass 0)))).2 = 1
  rw [relativeInterval_connects_ordered]
  have hi : chainH0Iso.inv orderedBoundaryClass = orderedBoundary :=
    congrArg (fun f : C0 ⟶ C0 => f orderedBoundary) chainH0Iso.hom_inv_id
  rw [hi,orderedBoundary_encode]

theorem relativeIntervalClass_nonzero : relativeSimplexClass 0 ≠ 0 := by
  intro h
  have h1 := relativeOrientationEval_identity
  rw [h,map_zero] at h1
  exact one_ne_zero h1.symm

#print axioms augmentation_inclusion
#print axioms ambientAug_boundary_zero
#print axioms ambientBoundaryToA_kills_A
#print axioms relativeBoundaryToA_mkQ
#print axioms relativeBoundaryToA_d21_zero
#print axioms connecting_beta
#print axioms cycles_boundary_augmentation_zero
#print axioms connecting_augmentation_zero
#print axioms ambient_identity_boundary
#print axioms relativeInterval_connects_ordered
#print axioms connectingToReduced_surjective
#print axioms relativeOrientationEval_identity
#print axioms relativeIntervalClass_nonzero

end
end WST.Hodge.RelativeIntervalConnecting
