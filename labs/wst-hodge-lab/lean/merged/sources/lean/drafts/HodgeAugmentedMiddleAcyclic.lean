import HodgeModuleCatConnecting
import HodgeAugmentedSmallCover

/-! Actual augmented two-cover middle homology vanishes whenever the
two actual augmented component homology objects vanish. This uses
cycle/boundary lifting componentwise and categorical homology
comparison, not a separately supplied chain contraction. -/
namespace WST.Hodge.AugmentedMiddleAcyclic
open CategoryTheory Limits
open WST.Hodge.AdditiveConnecting WST.Hodge.ModuleCatConnecting
open WST.Hodge.AugmentedSmallCover
noncomputable section
universe u

theorem isZero_of_middleExact (C : ZChain.{u}) (k : ℕ)
    (h : ∀ x : C.X (k+1), C.d (k+1) k x = 0 →
      ∃ y : C.X (k+2), C.d (k+2) (k+1) y = x) :
    IsZero (C.homology (k+1)) := by
  let Q := C.sc' (k+2) (k+1) k
  have hp : (ComplexShape.down ℕ).prev (k+1) = k+2 :=
    (ComplexShape.down ℕ).prev_eq' (by rfl)
  have hn : (ComplexShape.down ℕ).next (k+1) = k :=
    (ComplexShape.down ℕ).next_eq' (by rfl)
  let e := (additiveToShortHomology Q).trans
    (isoAddEquiv (C.homologyIsoSc' (k+2) (k+1) k hp hn).symm)
  apply IsZero.iff_id_eq_zero.mpr
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change x = 0
  obtain ⟨z,hz⟩ := QuotientAddGroup.mk'_surjective
    (boundaryCycles Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom
      (short_zero_apply Q)).range (e.symm x)
  have hcl : classOf Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom
      (short_zero_apply Q) z = e.symm x := hz
  have hcycle : C.d (k+1) k z.val = 0 := z.property
  obtain ⟨y,hy⟩ := h z.val hcycle
  have hzero : classOf Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom (short_zero_apply Q) z = 0 :=
    (class_zero_iff _ _ _ z).mpr ⟨y,hy⟩
  have he : e (classOf Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom (short_zero_apply Q) z) = x := by
    rw [hcl,AddEquiv.apply_symm_apply]
  exact he.symm.trans (by rw [hzero,map_zero])

variable (X : TopCat.{0}) (U V : Set X)

theorem middle_boundaries_componentwise (k : ℕ)
    (hU : IsZero ((DU X U).homology (k+1)))
    (hV : IsZero ((DV X V).homology (k+1)))
    (x : (middle X U V).X (k+1))
    (hx : (middle X U V).d (k+1) k x = 0) :
    ∃ y : (middle X U V).X (k+2), (middle X U V).d (k+2) (k+1) y = x := by
  have hu : (DU X U).d (k+1) k x.1 = 0 := congrArg Prod.fst hx
  have hv : (DV X V).d (k+1) k x.2 = 0 := congrArg Prod.snd hx
  obtain ⟨y,hy⟩ := middleExact_of_isZero (DU X U) k hU x.1 hu
  obtain ⟨z,hz⟩ := middleExact_of_isZero (DV X V) k hV x.2 hv
  refine ⟨(y,z),?_⟩
  exact Prod.ext hy hz

theorem middle_isZero (k : ℕ)
    (hU : IsZero ((DU X U).homology (k+1)))
    (hV : IsZero ((DV X V).homology (k+1))) :
    IsZero ((middle X U V).homology (k+1)) :=
  isZero_of_middleExact (middle X U V) k (middle_boundaries_componentwise X U V k hU hV)

#print axioms isZero_of_middleExact
#print axioms middle_boundaries_componentwise
#print axioms middle_isZero
end
end WST.Hodge.AugmentedMiddleAcyclic
