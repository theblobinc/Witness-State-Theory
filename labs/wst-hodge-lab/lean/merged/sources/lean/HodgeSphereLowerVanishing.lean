import HodgeSphereUpperVanishing

/-! Actual augmented integral sphere homology vanishes in every degree
strictly below its top shifted reduced degree. Nonempty overlaps give
surjective bottom augmentations; exactness in degree one follows by
correcting a lift by an overlap chain. Higher lower degrees iterate the
actual graded Mayer–Vietoris isomorphism. -/
namespace WST.Hodge.SphereLowerVanishing
open CategoryTheory Limits AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.SingularAlexanderWhitney (Coeff SingularSimplex generator singularSet)
open WST.Hodge.CubeRealCoordinates WST.Hodge.CubeEuclideanSphere
open WST.Hodge.SphereOpenCover WST.Hodge.SphereCoverDeformation
open WST.Hodge.SphereCoverHomology WST.Hodge.SphereCoverAugmentedHomology
open WST.Hodge.AugmentedSingularComplex WST.Hodge.AugmentedSmallCover
open WST.Hodge.AugmentedMiddleAcyclic WST.Hodge.AugmentedSmallCoverComparison
open WST.Hodge.ModuleCatConnecting WST.Hodge.SphereRankOne
open WST.Hodge.SphereUpperVanishing
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def nonemptySphere (n : ℕ) : euclideanSphere n :=
  ⟨fun i => if i=(0 : Fin (n+1)) then 1 else 0, by
    change sqSum (fun i : Fin (n+1) => if i=(0 : Fin (n+1)) then (1 : ℝ) else 0) = 1
    simp [sqSum,ite_pow]⟩

theorem aug_surj_of_point (T : TopCat.{0}) (p : T) :
    Function.Surjective ((augmented T).d 1 0) := by
  intro z
  let s : SingularSimplex T 0 :=
    (TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk 0))).symm
      (ContinuousMap.const _ p)
  change ℤ at z
  refine ⟨z • generator T s,?_⟩
  rw [augD_one_zero]
  calc
    augmentation T (z • generator T s) = z • augmentation T (generator T s) :=
      (augmentation T).hom.toAddMonoidHom.map_zsmul _ _
    _ = z := by rw [augmentation_generator]; change z * 1 = z; simp

theorem bottom_zero_of_surj (C : ZChain.{0})
    (h : Function.Surjective (C.d 1 0)) : IsZero (C.homology 0) := by
  have hp : C.homologyπ 0 = 0 := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    change C.homologyπ 0 z = 0
    obtain ⟨y,hy⟩ := h (C.iCycles 0 z)
    have hc : C.toCycles 1 0 y = z := by
      apply (ModuleCat.mono_iff_injective (C.iCycles 0)).mp inferInstance
      exact (congrArg (fun g : C.X 1 ⟶ C.X 0 => g y) (C.toCycles_i 1 0)).trans hy
    rw [← hc]
    exact congrArg (fun f : C.X 1 ⟶ C.homology 0 => f y)
      (C.toCycles_comp_homologyπ 1 0)
  apply (IsZero.iff_id_eq_zero _).mpr
  apply (cancel_epi (C.homologyπ 0)).mp
  rw [hp]
  simp

theorem sphere_bottom_zero (n : ℕ) : IsZero ((sphereD n).homology 0) :=
  bottom_zero_of_surj _ (aug_surj_of_point (sphereTop n) (nonemptySphere n))

theorem exact_bottom_degree_one {A M L : ZChain.{0}} (i : A ⟶ M) (q : M ⟶ L)
    (hA : Function.Surjective (A.d 1 0)) (hM : IsZero (M.homology 1))
    (hq : Function.Surjective (q.f 1))
    (he : ∀ n (x : M.X n), q.f n x = 0 ↔ ∃ y : A.X n, i.f n y = x) :
    IsZero (L.homology 1) := by
  apply isZero_of_middleExact L 0
  intro x hx
  obtain ⟨m,hm⟩ := hq x
  have hqdm : q.f 0 (M.d 1 0 m)=0 := by
    rw [← map_d q 1 0 m,hm,hx]
  obtain ⟨a,ha⟩ := (he 0 _).mp hqdm
  obtain ⟨b,hb⟩ := hA a
  have hm' : M.d 1 0 (m-i.f 1 b)=0 := by
    rw [map_sub,map_d i 1 0 b,hb,ha,sub_self]
  obtain ⟨w,hw⟩ := middleExact_of_isZero M 0 hM _ hm'
  refine ⟨q.f 2 w,?_⟩
  rw [map_d q 2 1 w,hw,map_sub,hm]
  have hqi := (he 1 (i.f 1 b)).mpr ⟨b,rfl⟩
  rw [hqi,sub_zero]

theorem sphere_first_zero (n : ℕ) : IsZero ((sphereD (n+1)).homology 1) := by
  have hI : Function.Surjective ((augmented (overlapTop n)).d 1 0) :=
    aug_surj_of_point (overlapTop n) (sphereToOverlap n (nonemptySphere n))
  have hsmall : IsZero ((coverSmall n).homology 1) :=
    exact_bottom_degree_one
      (leftChains (sphereTop (n+1)) (upper n) (lower n))
      (rightChains (sphereTop (n+1)) (upper n) (lower n)) hI
      (chart_middle_zero n 0)
      (right_surjective (sphereTop (n+1)) (upper n) (lower n) 1)
      (exact_at (sphereTop (n+1)) (upper n) (lower n))
  exact hsmall.of_iso (smallCoverHomologyIso (sphereTop (n+1)) (upper n) (lower n)
    (upper_open n) (lower_open n) (upper_lower_cover n) 1).symm

theorem sphere_below_zero (n k : ℕ) (h : k < n+1) :
    IsZero ((sphereD n).homology k) := by
  induction k generalizing n with
  | zero => exact sphere_bottom_zero n
  | succ k ih =>
    cases n with
    | zero => omega
    | succ n =>
      cases k with
      | zero => exact sphere_first_zero n
      | succ k =>
        have hz := ih n (by omega)
        let e := sphereStepAny n k
        apply (IsZero.iff_id_eq_zero _).mpr
        ext x
        apply e.injective
        have hh := congrArg (fun g : (sphereD n).homology (k+1) ⟶
            (sphereD n).homology (k+1) => g (e x)) ((IsZero.iff_id_eq_zero _).mp hz)
        change e x = 0 at hh
        change e x = e 0
        rw [map_zero]
        exact hh

theorem sphere_off_top_zero (n k : ℕ) (h : k ≠ n+1) :
    IsZero ((sphereD n).homology k) := by
  by_cases hl : k < n+1
  · exact sphere_below_zero n k hl
  · have he : k = n+(k-(n+2))+2 := by omega
    rw [he]
    exact sphere_upper_zero n (k-(n+2))

#print axioms nonemptySphere
#print axioms aug_surj_of_point
#print axioms bottom_zero_of_surj
#print axioms sphere_bottom_zero
#print axioms exact_bottom_degree_one
#print axioms sphere_first_zero
#print axioms sphere_below_zero
#print axioms sphere_off_top_zero
end
end WST.Hodge.SphereLowerVanishing
