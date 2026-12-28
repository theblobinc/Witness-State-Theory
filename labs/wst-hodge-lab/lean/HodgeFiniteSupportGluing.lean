import HodgeSupportHomologyLocalPair

/-! Finite union of closed support pieces. If single pieces and their
finite intersections have vanishing supported homology above D and
pointwise injectivity in degree D, the finite union inherits both.
The support restriction maps are actual nested relative quotients. -/
noncomputable section
namespace WST.Hodge.FiniteSupportGluing
open CategoryTheory Set
open WST.Hodge.SupportHomologyGluing WST.Hodge.SupportHomologyComparison
open WST.Hodge.SupportHomologyLocalPair
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

variable (X : TopCat.{0})

local instance relMod (S : Set X) (n : ℕ) : Module ℤ (relChains X S n) :=
  Submodule.Quotient.module (imageSub X S n)

abbrev supportC (K : Set X) := relativeComplex X Kᶜ
abbrev supportH (K : Set X) (n : ℕ) := H (supportC X K) n

def restrict {K L : Set X} (h : L ⊆ K) : supportC X K ⟶ supportC X L :=
  tripleRightChains X Kᶜ Lᶜ (compl_subset_compl.mpr h)

def restr {K L : Set X} (h : L ⊆ K) (n : ℕ) : supportH X K n →ₗ[ℤ] supportH X L n :=
  mapH (restrict X h) n

theorem restrict_comp {K L M : Set X} (hKL : L ⊆ K) (hLM : M ⊆ L) :
    restrict X hKL ≫ restrict X hLM = restrict X (hLM.trans hKL) := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  obtain ⟨z,rfl⟩ := (imageSub X Kᶜ n).mkQ_surjective x
  rfl

theorem restr_comp {K L M : Set X} (hKL : L ⊆ K) (hLM : M ⊆ L) (n : ℕ)
    (x : supportH X K n) :
    restr X hLM n (restr X hKL n x) = restr X (hLM.trans hKL) n x := by
  change ((mapH (restrict X hLM) n).comp (mapH (restrict X hKL) n)) x = _
  rw [← mapH_comp,restrict_comp]
  rfl

def pointRestr {K : Set X} {x : X} (hx : x ∈ K) (n : ℕ) :
    supportH X K n →ₗ[ℤ] supportH X ({x} : Set X) n :=
  restr X (singleton_subset_iff.mpr hx) n

theorem pointRestr_comp {K L : Set X} (h : L ⊆ K) {x : X} (hx : x ∈ L) (n : ℕ)
    (a : supportH X K n) :
    pointRestr X hx n (restr X h n a) = pointRestr X (h hx) n a :=
  restr_comp X h (singleton_subset_iff.mpr hx) n a

def Good (D : ℕ) (K : Set X) : Prop :=
  (∀ n : ℕ, D < n → ∀ z : supportH X K n, z = 0) ∧
  (∀ z : supportH X K D, (∀ x (hx : x ∈ K), pointRestr X hx D z = 0) → z = 0)

/-- The empty support has zero actual relative homology: the inclusion
of X into itself through the all-point subspace is split surjective. -/
theorem univImage (n : ℕ) : imageSub X Set.univ n = ⊤ := by
  apply top_unique
  intro z hz
  let e : X ⟶ TopCat.of (Set.univ : Set X) :=
    TopCat.ofHom ⟨fun x => ⟨x,Set.mem_univ _⟩,continuous_id.subtype_mk _⟩
  have he : e ≫ inclusion X Set.univ = 𝟙 X := by ext x; rfl
  have h := singularF.map_comp e (inclusion X Set.univ)
  rw [he,singularF.map_id] at h
  exact ⟨(singularF.map e).f n z,
    (congrArg (fun f : absC X ⟶ absC X => f.f n z) h).symm⟩

theorem emptyVanishing (n : ℕ) (z : supportH X ∅ n) : z = 0 := by
  obtain ⟨a,rfl⟩ := (Bnd (supportC X ∅) n).mkQ_surjective z
  have ha : a.val = 0 := by
    obtain ⟨b,hb⟩ := (imageSub X ((∅ : Set X)ᶜ) (n+1)).mkQ_surjective a.val
    have h : b ∈ imageSub X ((∅ : Set X)ᶜ) (n+1) := by
      rw [compl_empty,univImage]
      trivial
    have hz : (imageSub X ((∅ : Set X)ᶜ) (n+1)).mkQ b = 0 := by
      rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
      exact h
    exact hb.symm.trans hz
  have h : a = 0 := Subtype.ext ha
  rw [h,map_zero]

theorem good_empty (D : ℕ) : Good X D ∅ :=
  ⟨fun n _ z => emptyVanishing X n z,fun z _ => emptyVanishing X D z⟩

theorem union_good (D : ℕ) (K L : Set X) (hK : IsClosed K) (hL : IsClosed L)
    (gK : Good X D K) (gL : Good X D L) (gI : Good X D (K∩L)) :
    Good X D (K∪L) := by
  have hUnion : (K∪L)ᶜ = Kᶜ ∩ Lᶜ := compl_union _ _
  have hInter : (K∩L)ᶜ = Kᶜ ∪ Lᶜ := compl_inter _ _
  have inj (n : ℕ) (hn : D < n+1) (a b : supportH X (K∪L) n)
      (hu : restr X Set.subset_union_left n a = restr X Set.subset_union_left n b)
      (hv : restr X Set.subset_union_right n a = restr X Set.subset_union_right n b) : a=b := by
    have hi : ∀ z : H (relativeComplex X (Kᶜ ∪ Lᶜ)) (n+1), z=0 := by
      rw [← hInter]
      exact gI.1 _ hn
    have aux (S : Set X) (hS : S = Kᶜ ∩ Lᶜ) (hSU : S ⊆ Kᶜ) (hSV : S ⊆ Lᶜ)
        (a b : H (relativeComplex X S) n)
        (hu : mapH (tripleRightChains X S Kᶜ hSU) n a = mapH (tripleRightChains X S Kᶜ hSU) n b)
        (hv : mapH (tripleRightChains X S Lᶜ hSV) n a = mapH (tripleRightChains X S Lᶜ hSV) n b) : a=b := by
      subst S
      exact local_glue_unique X Kᶜ Lᶜ hK.isOpen_compl hL.isOpen_compl n hi a b hu hv
    exact aux _ hUnion (compl_subset_compl.mpr Set.subset_union_left)
      (compl_subset_compl.mpr Set.subset_union_right) a b hu hv
  constructor
  · intro n hn z
    apply inj n (Nat.lt.step hn) z 0
    · rw [map_zero]; exact gK.1 n hn _
    · rw [map_zero]; exact gL.1 n hn _
  · intro z hz
    apply inj D (Nat.lt_succ_self D) z 0
    · rw [map_zero]
      apply gK.2
      intro x hx
      rw [pointRestr_comp]
      exact hz x (Set.subset_union_left hx)
    · rw [map_zero]
      apply gL.2
      intro x hx
      rw [pointRestr_comp]
      exact hz x (Set.subset_union_right hx)

def unionList : List (Set X) → Set X
  | [] => ∅
  | K::ks => K ∪ unionList ks

theorem unionList_closed (ks : List (Set X)) (hc : ∀ K ∈ ks, IsClosed K) :
    IsClosed (unionList X ks) := by
  induction ks with
  | nil => exact isClosed_empty
  | cons K ks ih =>
    exact (hc K (by simp)).union (ih (fun L h => hc L (by simp [h])))

theorem inter_unionList (K : Set X) (ks : List (Set X)) :
    K ∩ unionList X ks = unionList X (ks.map (K∩·)) := by
  induction ks with
  | nil => simp [unionList]
  | cons L ks ih => simp only [unionList,List.map_cons,inter_union_distrib_left,ih]

theorem finite_good (D : ℕ) (P : Set X → Prop)
    (pClosed : ∀ K, P K → IsClosed K) (pInter : ∀ K L, P K → P L → P (K∩L))
    (pGood : ∀ K, P K → Good X D K) (ks : List (Set X))
    (hp : ∀ K ∈ ks, P K) : Good X D (unionList X ks) := by
  have strong : ∀ m : ℕ, ∀ ls : List (Set X), ls.length = m →
      (∀ K ∈ ls, P K) → Good X D (unionList X ls) := by
    intro m
    induction m using Nat.strong_induction_on with
    | h m ih =>
      intro ls hm hs
      cases ls with
      | nil => exact good_empty X D
      | cons K ls =>
        have hlt : ls.length < m := by simp at hm; omega
        have hK := hs K (by simp)
        have hls : ∀ L ∈ ls, P L := fun L h => hs L (by simp [h])
        have hMapped : ∀ L ∈ ls.map (K∩·), P L := by
          intro L h
          obtain ⟨T,hT,rfl⟩ := List.mem_map.mp h
          exact pInter K T hK (hls T hT)
        have gL := ih ls.length hlt ls rfl hls
        have gI := ih (ls.map (K∩·)).length (by simpa using hlt) (ls.map (K∩·)) rfl hMapped
        rw [← inter_unionList] at gI
        exact union_good X D K (unionList X ls) (pClosed K hK)
          (unionList_closed X ls (fun L h => pClosed L (hls L h))) (pGood K hK) gL gI
  exact strong ks.length ks rfl hp

#print axioms restrict_comp
#print axioms restr_comp
#print axioms pointRestr_comp
#print axioms univImage
#print axioms emptyVanishing
#print axioms good_empty
#print axioms union_good
#print axioms unionList_closed
#print axioms inter_unionList
#print axioms finite_good
end WST.Hodge.FiniteSupportGluing
