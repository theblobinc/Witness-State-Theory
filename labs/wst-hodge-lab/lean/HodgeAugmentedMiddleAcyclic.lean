import HodgeModuleCatAcyclic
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

#print axioms middle_boundaries_componentwise
#print axioms middle_isZero
end
end WST.Hodge.AugmentedMiddleAcyclic
