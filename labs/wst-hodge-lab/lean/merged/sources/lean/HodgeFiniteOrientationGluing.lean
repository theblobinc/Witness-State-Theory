import HodgeFiniteSupportGluing

/-! Actual finite orientation class gluing for closed supports. The
class on a union is characterized by its images at all points. It is
constructed using literal supported homology local-pair gluing and
pointwise detection on the intersection. The finite-cover theorem
uses no abstract fundamental-class axioms. -/
namespace WST.Hodge.FiniteOrientationGluing
open CategoryTheory Set
open WST.Hodge.SupportHomologyGluing WST.Hodge.SupportHomologyLocalPair
open WST.Hodge.FiniteSupportGluing
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
noncomputable section

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

variable (X : TopCat.{0}) (D : ℕ)
variable (o : ∀ x : X, supportH X ({x} : Set X) D)

def Oriented (K : Set X) (a : supportH X K D) : Prop :=
  ∀ x (hx : x ∈ K), pointRestr X hx D a = o x

theorem oriented_restriction {K L : Set X} (hLK : L ⊆ K)
    {a : supportH X K D} (ha : Oriented X D o K a) :
    Oriented X D o L (restr X hLK D a) := by
  intro x hx
  rw [pointRestr_comp]
  exact ha x (hLK hx)

theorem oriented_unique {K : Set X} (gK : Good X D K) {a b : supportH X K D}
    (ha : Oriented X D o K a) (hb : Oriented X D o K b) : a = b := by
  apply sub_eq_zero.mp
  apply gK.2
  intro x hx
  rw [map_sub,ha x hx,hb x hx,sub_self]

theorem oriented_empty : Oriented X D o ∅ 0 := by
  intro x hx
  exact hx.elim

theorem union_oriented (K L : Set X) (hK : IsClosed K) (hL : IsClosed L)
    (gI : Good X D (K∩L)) (a : supportH X K D) (b : supportH X L D)
    (ha : Oriented X D o K a) (hb : Oriented X D o L b) :
    ∃ z : supportH X (K∪L) D, Oriented X D o (K∪L) z := by
  have hAgree : restr X (Set.inter_subset_left : K∩L ⊆ K) D a =
      restr X (Set.inter_subset_right : K∩L ⊆ L) D b :=
    oriented_unique X D o gI
      (oriented_restriction X D o Set.inter_subset_left ha)
      (oriented_restriction X D o Set.inter_subset_right hb)
  have hU : (K∪L)ᶜ = Kᶜ ∩ Lᶜ := compl_union _ _
  have hI : (K∩L)ᶜ = Kᶜ ∪ Lᶜ := compl_inter _ _
  have aux (S : Set X) (hS : S = Kᶜ∪Lᶜ)
      (hKS : Kᶜ ⊆ S) (hLS : Lᶜ ⊆ S)
      (agree : mapH (tripleRightChains X Kᶜ S hKS) D a =
        mapH (tripleRightChains X Lᶜ S hLS) D b)
      (T : Set X) (hT : T = Kᶜ∩Lᶜ)
      (hTK : T ⊆ Kᶜ) (hTL : T ⊆ Lᶜ) :
      ∃ z : H (relativeComplex X T) D,
        mapH (tripleRightChains X T Kᶜ hTK) D z = a ∧
        mapH (tripleRightChains X T Lᶜ hTL) D z = b := by
    subst S
    subst T
    exact local_glue_exists X Kᶜ Lᶜ hK.isOpen_compl hL.isOpen_compl D a b agree
  obtain ⟨z,hza,hzb⟩ := aux _ hI
    (compl_subset_compl.mpr Set.inter_subset_left)
    (compl_subset_compl.mpr Set.inter_subset_right) hAgree _ hU
    (compl_subset_compl.mpr Set.subset_union_left)
    (compl_subset_compl.mpr Set.subset_union_right)
  refine ⟨z,?_⟩
  intro x hx
  rcases hx with hx | hx
  · rw [← pointRestr_comp X Set.subset_union_left hx D z]
    change pointRestr X hx D (mapH (tripleRightChains X (K∪L)ᶜ Kᶜ _) D z) = _
    rw [hza]
    exact ha x hx
  · rw [← pointRestr_comp X Set.subset_union_right hx D z]
    change pointRestr X hx D (mapH (tripleRightChains X (K∪L)ᶜ Lᶜ _) D z) = _
    rw [hzb]
    exact hb x hx

theorem finite_oriented (P : Set X → Prop)
    (pClosed : ∀ K, P K → IsClosed K)
    (pInter : ∀ K L, P K → P L → P (K∩L))
    (pGood : ∀ K, P K → Good X D K)
    (ks : List (Set X)) (hp : ∀ K ∈ ks, P K)
    (hOrient : ∀ K ∈ ks, ∃ a : supportH X K D, Oriented X D o K a) :
    ∃! z : supportH X (unionList X ks) D, Oriented X D o (unionList X ks) z := by
  have ex : ∃ z : supportH X (unionList X ks) D, Oriented X D o (unionList X ks) z := by
    induction ks with
    | nil => exact ⟨0,oriented_empty X D o⟩
    | cons K ls ih =>
      have hk := hp K (by simp)
      have hls : ∀ L ∈ ls, P L := fun L h => hp L (by simp [h])
      obtain ⟨a,ha⟩ := hOrient K (by simp)
      obtain ⟨b,hb⟩ := ih hls (fun L h => hOrient L (by simp [h]))
      have hMapped : ∀ L ∈ ls.map (K∩·), P L := by
        intro L h
        obtain ⟨T,hT,rfl⟩ := List.mem_map.mp h
        exact pInter K T hk (hls T hT)
      have gI := finite_good X D P pClosed pInter pGood (ls.map (K∩·)) hMapped
      rw [← inter_unionList] at gI
      exact union_oriented X D o K (unionList X ls) (pClosed K hk)
        (unionList_closed X ls (fun L h => pClosed L (hls L h))) gI a b ha hb
  obtain ⟨a,ha⟩ := ex
  have g := finite_good X D P pClosed pInter pGood ks hp
  exact ⟨a,ha,fun b hb => oriented_unique X D o g hb ha⟩

theorem orientation_on_cover (P : Set X → Prop)
    (pClosed : ∀ K, P K → IsClosed K)
    (pInter : ∀ K L, P K → P L → P (K∩L))
    (pGood : ∀ K, P K → Good X D K)
    (ks : List (Set X)) (hp : ∀ K ∈ ks, P K)
    (hOrient : ∀ K ∈ ks, ∃ a : supportH X K D, Oriented X D o K a)
    (hcover : unionList X ks = Set.univ) :
    ∃! z : supportH X Set.univ D, Oriented X D o Set.univ z := by
  rw [← hcover]
  exact finite_oriented X D o P pClosed pInter pGood ks hp hOrient

#print axioms Oriented
#print axioms oriented_restriction
#print axioms oriented_unique
#print axioms oriented_empty
#print axioms union_oriented
#print axioms finite_oriented
#print axioms orientation_on_cover
end
end WST.Hodge.FiniteOrientationGluing
