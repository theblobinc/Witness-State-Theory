import HodgeSphereRankOne
import HodgeAugmentedPointBasis
import HodgeModuleCatAcyclic

/-! Actual shifted reduced integral sphere homology above the top degree.
All positive-degree singular generators on the two-point boundary are
constant; transport between consecutive dimensions gives an exact
alternating differential. The actual Mayer–Vietoris connecting map is
then iterated at arbitrary positive shifted degree. -/
namespace WST.Hodge.SphereUpperVanishing
open CategoryTheory Limits AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.IntervalBoundary WST.Hodge.AugmentedSingularComplex
open WST.Hodge.AugmentedPointBasis (altCount altCount_pair altCount_binary)
open WST.Hodge.SphereRankOne WST.Hodge.SphereCoverHomology
open WST.Hodge.SphereCoverAugmentedHomology WST.Hodge.SphereOpenCover
open WST.Hodge.SphereZeroReduced WST.Hodge.AugmentedSmallCover
open WST.Hodge.AugmentedMiddleAcyclic WST.Hodge.AugmentedSmallCoverComparison
open WST.Hodge.ModuleCatConnecting
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def constSimplex (n : ℕ) (i : Fin 2) : SingularSimplex BTop n :=
  (TopCat.toSSetObjEquiv BTop (Opposite.op (SimplexCategory.mk n))).symm
    (ContinuousMap.const _ (vertex i))

theorem constSimplex_inj (n : ℕ) : Function.Injective (constSimplex n) := by
  intro i j h
  apply vertex_injective
  have he := congrArg (fun s : SingularSimplex BTop n =>
    TopCat.toSSetObjEquiv BTop (Opposite.op (SimplexCategory.mk n)) s
      (StdSimplex.single (R := ℝ) (0 : Fin (n+1)))) h
  simpa [constSimplex] using he

theorem constSimplex_surj (n : ℕ) : Function.Surjective (constSimplex n) := by
  intro s
  let f := TopCat.toSSetObjEquiv BTop (Opposite.op (SimplexCategory.mk n)) s
  obtain ⟨i,hi⟩ := vertex_surjective (f (StdSimplex.single (R := ℝ) (0 : Fin (n+1))))
  refine ⟨i,?_⟩
  apply (TopCat.toSSetObjEquiv BTop (Opposite.op (SimplexCategory.mk n))).injective
  simp only [constSimplex,Equiv.apply_symm_apply]
  ext w : 1
  change vertex i = f w
  exact hi.trans (boundaryContinuous_constant n f _ _)

def simplexLabel (n : ℕ) : SingularSimplex BTop n ≃ Fin 2 :=
  (Equiv.ofBijective (constSimplex n) ⟨constSimplex_inj n,constSimplex_surj n⟩).symm

theorem label_const (n : ℕ) (i : Fin 2) : simplexLabel n (constSimplex n i)=i :=
  (Equiv.ofBijective (constSimplex n) ⟨constSimplex_inj n,constSimplex_surj n⟩).symm_apply_apply i

theorem const_face (n : ℕ) (i : Fin 2) (j : Fin (n+2)) :
    (singularSet BTop).δ j (constSimplex (n+1) i) = constSimplex n i := by
  rw [← representativeFace_eq_delta]
  apply (TopCat.toSSetObjEquiv BTop (Opposite.op (SimplexCategory.mk n))).injective
  simp only [representativeFace,constSimplex,Equiv.apply_symm_apply]
  ext w : 1
  rfl

def bridge (n m : ℕ) : (absC BTop).X n ⟶ (absC BTop).X m :=
  Sigma.desc (fun s : SingularSimplex BTop n =>
    absGen (constSimplex m (simplexLabel n s)))

theorem bridge_gen (n m : ℕ) (i : Fin 2) :
    absGen (constSimplex n i) ≫ bridge n m = absGen (constSimplex m i) := by
  change (singularSet BTop).ιChainComplex (constSimplex n i) ≫
      Sigma.desc (fun s : SingularSimplex BTop n =>
        absGen (constSimplex m (simplexLabel n s))) = _
  rw [SSet.ιChainComplex,Sigma.ι_comp_desc,label_const]

theorem bridge_comp (n m : ℕ) :
    bridge n m ≫ bridge m n = 𝟙 ((absC BTop).X n) := by
  apply SSet.chainComplex_hom_ext
  intro s
  obtain ⟨i,rfl⟩ := constSimplex_surj n s
  change absGen (constSimplex n i) ≫ (bridge n m ≫ bridge m n) =
    absGen (constSimplex n i) ≫ 𝟙 _
  rw [←Category.assoc,bridge_gen,bridge_gen,Category.comp_id]

theorem boundary_factor (n : ℕ) :
    (absC BTop).d (n+1) n = altCount (n+2) • bridge (n+1) n := by
  apply SSet.chainComplex_hom_ext
  intro s
  obtain ⟨i,rfl⟩ := constSimplex_surj (n+1) s
  change (singularSet BTop).ιChainComplex (R := Coeff) (constSimplex (n+1) i) ≫
    ((singularSet BTop).chainComplex Coeff).d (n+1) n =
    absGen (constSimplex (n+1) i) ≫ (altCount (n+2) • bridge (n+1) n)
  rw [SSet.ιChainComplex_d,Preadditive.comp_zsmul,bridge_gen]
  simp only [const_face]
  rw [← Finset.sum_smul]
  have hs : (∑ j : Fin (n+2), (-1 : ℤ)^j.val)=altCount (n+2) :=
    Fin.sum_univ_eq_sum_range (fun j : ℕ => (-1 : ℤ)^j) (n+2)
  rw [hs]
  rfl

theorem boundary_upper_zero (n : ℕ) : IsZero (D.homology (n+2)) := by
  apply isZero_of_middleExact D (n+1)
  intro x hx
  change (absC BTop).d (n+1) n x = 0 at hx
  change ∃ y : (absC BTop).X (n+2), (absC BTop).d (n+2) (n+1) y = x
  rw [boundary_factor] at hx
  rcases altCount_binary (n+2) with h0|h1
  · have h2 : altCount (n+3)=1 := by
      have h : altCount (n+3)+altCount (n+2)=1 := altCount_pair (n+2)
      omega
    refine ⟨bridge (n+1) (n+2) x, ?_⟩
    rw [boundary_factor,h2,one_zsmul]
    exact congrArg (fun g : (absC BTop).X (n+1) ⟶ (absC BTop).X (n+1) => g x)
      (bridge_comp (n+1) (n+2))
  · rw [h1,one_zsmul] at hx
    have hz := congrArg (fun g : (absC BTop).X (n+1) ⟶ (absC BTop).X (n+1) => g x)
      (bridge_comp (n+1) n)
    change bridge n (n+1) (bridge (n+1) n x) = x at hz
    rw [hx,map_zero] at hz
    exact ⟨0, (map_zero _).trans hz⟩

theorem sphereZero_upper_zero (n : ℕ) : IsZero ((sphereD 0).homology (n+2)) :=
  (boundary_upper_zero n).of_iso (HomologicalComplex.homologyMapIso augmentedSphereIso (n+2)).symm

def sphereStepAny (n k : ℕ) :
    (sphereD (n+1)).homology (k+2) ≃+ (sphereD n).homology (k+1) :=
  (isoAddEquiv
    (smallCoverHomologyIso (sphereTop (n+1)) (upper n) (lower n)
      (upper_open n) (lower_open n) (upper_lower_cover n) (k+2)).symm).trans
    ((gradedConnectingIso (leftChains (sphereTop (n+1)) (upper n) (lower n))
      (rightChains (sphereTop (n+1)) (upper n) (lower n)) k
      (left_injective (sphereTop (n+1)) (upper n) (lower n))
      (right_surjective (sphereTop (n+1)) (upper n) (lower n))
      (exact_at (sphereTop (n+1)) (upper n) (lower n))
      (chart_middle_zero n (k+1)) (chart_middle_zero n k)).trans
        (isoAddEquiv (overlapAugHomologyIso n (k+1))))

theorem sphere_upper_zero (n k : ℕ) : IsZero ((sphereD n).homology (n+k+2)) := by
  induction n with
  | zero => simpa using sphereZero_upper_zero k
  | succ n ih =>
    have e : (sphereD (n+1)).homology (n+1+k+2) ≃+
        (sphereD n).homology (n+k+2) := by
      have h₁ : n+1+k+2 = n+k+1+2 := by omega
      have h₂ : n+k+2 = n+k+1+1 := by omega
      rw [h₁,h₂]
      exact sphereStepAny n (n+k+1)
    apply (IsZero.iff_id_eq_zero _).mpr
    ext x
    apply e.injective
    have h := congrArg (fun g : (sphereD n).homology (n+k+2) ⟶
        (sphereD n).homology (n+k+2) => g (e x)) ((IsZero.iff_id_eq_zero _).mp ih)
    change e x = 0 at h
    change e x = e 0
    rw [map_zero]
    exact h

#print axioms constSimplex_inj
#print axioms constSimplex_surj
#print axioms const_face
#print axioms bridge_comp
#print axioms boundary_factor
#print axioms boundary_upper_zero
#print axioms sphereZero_upper_zero
#print axioms sphereStepAny
#print axioms sphere_upper_zero
end
end WST.Hodge.SphereUpperVanishing
