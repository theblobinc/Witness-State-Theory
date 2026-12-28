import HodgeSupportHomologyComparison

/-! Literal pair-of-local-classes form of supported relative homology
gluing. The two product coordinates and the actual intersection
difference are identified with the nested-pair restriction maps. -/
noncomputable section
namespace WST.Hodge.SupportHomologyLocalPair
open CategoryTheory
open WST.Hodge.SupportMayerVietoris WST.Hodge.SupportHomologyGluing
open WST.Hodge.SupportHomologyComparison
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

variable (X : TopCat.{0}) (U V : Set X)

def projU : middle X U V ⟶ C X U where
  f n := ofAdd {toFun := Prod.fst, map_zero' := rfl, map_add' := fun _ _ => rfl}
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

def projV : middle X U V ⟶ C X V where
  f n := ofAdd {toFun := Prod.snd, map_zero' := rfl, map_add' := fun _ _ => rfl}
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

def pairZ (n : ℕ) (u : Z (C X U) n) (v : Z (C X V) n) : Z (middle X U V) n :=
  ⟨(u.val,v.val),Prod.ext u.property v.property⟩

theorem pairU (n : ℕ) (u : Z (C X U) n) (v : Z (C X V) n) :
    mapH (projU X U V) n ((Bnd (middle X U V) n).mkQ (pairZ X U V n u v)) =
      (Bnd (C X U) n).mkQ u := rfl

theorem pairV (n : ℕ) (u : Z (C X U) n) (v : Z (C X V) n) :
    mapH (projV X U V) n ((Bnd (middle X U V) n).mkQ (pairZ X U V n u v)) =
      (Bnd (C X V) n).mkQ v := rfl

theorem proj_joint_injective (n : ℕ) (a b : H (middle X U V) n)
    (hu : mapH (projU X U V) n a = mapH (projU X U V) n b)
    (hv : mapH (projV X U V) n a = mapH (projV X U V) n b) : a=b := by
  obtain ⟨a,rfl⟩ := (Bnd (middle X U V) n).mkQ_surjective a
  obtain ⟨b,rfl⟩ := (Bnd (middle X U V) n).mkQ_surjective b
  rw [mapH_mk,mapH_mk,← sub_eq_zero,← map_sub,bnd_iff] at hu hv
  obtain ⟨x,hx⟩ := hu
  obtain ⟨y,hy⟩ := hv
  apply q_eq_of_boundary
  exact ⟨(x,y),Prod.ext hx hy⟩

theorem restrictU (n : ℕ) (a : H (L X U V) n) :
    mapH (projU X U V) n (supportedRestrict X U V n a) =
      mapH (toU X U V) n a := by
  have h : left X U V ≫ projU X U V = toU X U V := by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl
  change ((mapH (projU X U V) n).comp (mapH (left X U V) n)) a = _
  rw [← mapH_comp,h]

theorem restrictV (n : ℕ) (a : H (L X U V) n) :
    mapH (projV X U V) n (supportedRestrict X U V n a) =
      mapH (toV X U V) n a := by
  have h : left X U V ≫ projV X U V = toV X U V := by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl
  change ((mapH (projV X U V) n).comp (mapH (left X U V) n)) a = _
  rw [← mapH_comp,h]

abbrev toUnionU := tripleRightChains X U (U∪V) Set.subset_union_left
abbrev toUnionV := tripleRightChains X V (U∪V) Set.subset_union_right

theorem actual_difference_pair (hU : IsOpen U) (hV : IsOpen V) (n : ℕ)
    (u : Z (C X U) n) (v : Z (C X V) n) :
    actualDifference X U V hU hV n ((Bnd (middle X U V) n).mkQ (pairZ X U V n u v)) =
      mapH (toUnionU X U V) n ((Bnd (C X U) n).mkQ u) -
      mapH (toUnionV X U V) n ((Bnd (C X V) n).mkQ v) := by
  change ((mapH (comparison X U V hU hV).hom n).comp
    (mapH (right X U V) n)) ((Bnd (middle X U V) n).mkQ (pairZ X U V n u v)) = _
  rw [← mapH_comp,mapH_mk,mapH_mk,mapH_mk,← map_sub]
  congr 1
  apply Subtype.ext
  have hu : ∃ x, (imageSub X U (n+1)).mkQ x = u.val :=
    (imageSub X U (n+1)).mkQ_surjective u.val
  have hv : ∃ y, (imageSub X V (n+1)).mkQ y = v.val :=
    (imageSub X V (n+1)).mkQ_surjective v.val
  obtain ⟨x,hx⟩ := hu
  obtain ⟨y,hy⟩ := hv
  change (comparison X U V hU hV).hom.f (n+1)
    (qU X U V (n+1) u.val - qV X U V (n+1) v.val) =
    (toUnionU X U V).f (n+1) u.val - (toUnionV X U V).f (n+1) v.val
  rw [map_sub,← hx,← hy]
  rfl

theorem local_glue_exists (hU : IsOpen U) (hV : IsOpen V) (n : ℕ)
    (u : H (C X U) n) (v : H (C X V) n)
    (agree : mapH (toUnionU X U V) n u = mapH (toUnionV X U V) n v) :
    ∃ a : H (L X U V) n, mapH (toU X U V) n a = u ∧ mapH (toV X U V) n a = v := by
  obtain ⟨u,rfl⟩ := (Bnd (C X U) n).mkQ_surjective u
  obtain ⟨v,rfl⟩ := (Bnd (C X V) n).mkQ_surjective v
  let b := (Bnd (middle X U V) n).mkQ (pairZ X U V n u v)
  have hz : actualDifference X U V hU hV n b = 0 := by
    rw [actual_difference_pair,agree,sub_self]
  obtain ⟨a,ha⟩ := actual_glue_exists X U V hU hV n b hz
  exact ⟨a,by rw [← restrictU,ha]; exact pairU X U V n u v,
    by rw [← restrictV,ha]; exact pairV X U V n u v⟩

theorem local_glue_unique (hU : IsOpen U) (hV : IsOpen V) (n : ℕ)
    (vanish : ∀ z : H (C X (U∪V)) (n+1), z = 0)
    (a b : H (L X U V) n)
    (hu : mapH (toU X U V) n a = mapH (toU X U V) n b)
    (hv : mapH (toV X U V) n a = mapH (toV X U V) n b) : a=b := by
  apply actual_glue_unique X U V hU hV n vanish
  apply proj_joint_injective
  · rw [restrictU,restrictU]; exact hu
  · rw [restrictV,restrictV]; exact hv

theorem local_glue_unique_exists (hU : IsOpen U) (hV : IsOpen V) (n : ℕ)
    (u : H (C X U) n) (v : H (C X V) n)
    (agree : mapH (toUnionU X U V) n u = mapH (toUnionV X U V) n v)
    (vanish : ∀ z : H (C X (U∪V)) (n+1), z = 0) :
    ∃! a : H (L X U V) n, mapH (toU X U V) n a = u ∧ mapH (toV X U V) n a = v := by
  obtain ⟨a,ha,hb⟩ := local_glue_exists X U V hU hV n u v agree
  exact ⟨a,⟨ha,hb⟩,fun b hb' => local_glue_unique X U V hU hV n vanish b a
    (hb'.1.trans ha.symm) (hb'.2.trans hb.symm)⟩

#print axioms pairZ
#print axioms pairU
#print axioms pairV
#print axioms proj_joint_injective
#print axioms restrictU
#print axioms restrictV
#print axioms actual_difference_pair
#print axioms local_glue_exists
#print axioms local_glue_unique
#print axioms local_glue_unique_exists
end WST.Hodge.SupportHomologyLocalPair
