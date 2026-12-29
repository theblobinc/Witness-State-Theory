import HodgeCompactChainWitness
import HodgeSupportHomologyGluing

/-! Genuine finite singular-chain witness for continuity of positive-degree
supported homology. Every class over a closed support lifts over an open
neighborhood of that support; vanishing at a point has a literal finite
boundary witness already valid over a neighborhood of that point.
All groups are actual relative cycle/boundary quotients. -/
namespace WST.Hodge.CompactRelativeWitness
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.CompactChainWitness WST.Hodge.SupportHomologyGluing
noncomputable section

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)
local instance relMod (X : TopCat.{0}) (A : Set X) (n : ℕ) :
    Module ℤ (relChains X A n) := Submodule.Quotient.module (imageSub X A n)

variable (X : TopCat.{0}) (A : Set X) (n : ℕ)

abbrev abBoundary (c : (absC X).X (n+1)) : (absC X).X n := (absC X).d (n+1) n c

theorem relCycle_iff (c : (absC X).X (n+1)) :
    d (relativeComplex X A) n ((imageSub X A (n+1)).mkQ c) = 0 ↔
      abBoundary X n c ∈ imageSub X A n := by
  change relD X A (n+1) n ((imageSub X A (n+1)).mkQ c) = 0 ↔ _
  rw [relD_mkQ,← LinearMap.mem_ker,Submodule.ker_mkQ]

def absCycle (c : (absC X).X (n+1)) (hc : abBoundary X n c ∈ imageSub X A n) :
    Z (relativeComplex X A) n :=
  ⟨(imageSub X A (n+1)).mkQ c,(relCycle_iff X A n c).mpr hc⟩

def absClass (c : (absC X).X (n+1)) (hc : abBoundary X n c ∈ imageSub X A n) :
    H (relativeComplex X A) n :=
  (Bnd (relativeComplex X A) n).mkQ (absCycle X A n c hc)

theorem absClass_surj (z : H (relativeComplex X A) n) :
    ∃ (c : (absC X).X (n+1)) (hc : abBoundary X n c ∈ imageSub X A n),
      absClass X A n c hc = z := by
  obtain ⟨y,rfl⟩ := (Bnd (relativeComplex X A) n).mkQ_surjective z
  obtain ⟨c,hc⟩ := (imageSub X A (n+1)).mkQ_surjective y.val
  have hd : abBoundary X n c ∈ imageSub X A n :=
    (relCycle_iff X A n c).mp (by rw [hc]; exact y.property)
  refine ⟨c,hd,?_⟩
  unfold absClass
  congr 1
  exact Subtype.ext hc

theorem absClass_restriction (B : Set X) (hAB : A ⊆ B)
    (c : (absC X).X (n+1)) (hc : abBoundary X n c ∈ imageSub X A n) :
    mapH (tripleRightChains X A B hAB) n (absClass X A n c hc) =
      absClass X B n c (nestedImages X A B hAB n hc) := rfl

theorem absClass_null_iff (c : (absC X).X (n+1)) (hc : abBoundary X n c ∈ imageSub X A n) :
    absClass X A n c hc = 0 ↔
      ∃ b : (absC X).X (n+2), c - (absC X).d (n+2) (n+1) b ∈ imageSub X A (n+1) := by
  rw [absClass,bnd_iff]
  constructor
  · rintro ⟨b,hb⟩
    obtain ⟨w,rfl⟩ := (imageSub X A (n+2)).mkQ_surjective b
    refine ⟨w,?_⟩
    change relD X A (n+2) (n+1) ((imageSub X A (n+2)).mkQ w) =
      (imageSub X A (n+1)).mkQ c at hb
    rw [relD_mkQ] at hb
    have h : c - (absC X).d (n+2) (n+1) w ∈ LinearMap.ker (imageSub X A (n+1)).mkQ := by
      rw [LinearMap.mem_ker,map_sub,hb,sub_self]
    rwa [Submodule.ker_mkQ] at h
  · rintro ⟨b,hb⟩
    refine ⟨(imageSub X A (n+2)).mkQ b,?_⟩
    change relD X A (n+2) (n+1) ((imageSub X A (n+2)).mkQ b) =
      (imageSub X A (n+1)).mkQ c
    rw [relD_mkQ]
    have h : (imageSub X A (n+1)).mkQ (c - (absC X).d (n+2) (n+1) b) = 0 := by
      change _ ∈ LinearMap.ker (imageSub X A (n+1)).mkQ
      rwa [Submodule.ker_mkQ]
    rw [map_sub,sub_eq_zero] at h
    exact h.symm

/-- Boundary of the same absolute chain avoids an open neighborhood of
a support once it avoids the support itself. -/
theorem cycle_neighborhood [T2Space X] (K : Set X)
    (c : (absC X).X (n+1)) (hc : abBoundary X n c ∈ imageSub X Kᶜ n) :
    ∃ U : Set X, IsOpen U ∧ K ⊆ U ∧ abBoundary X n c ∈ imageSub X Uᶜ n := by
  obtain ⟨L,hL,hLK,hcL⟩ := compact_chain_witness X Kᶜ n (abBoundary X n c) hc
  refine ⟨Lᶜ,hL.isClosed.isOpen_compl,?_,?_⟩
  · exact fun x hx h => hLK h hx
  · simpa using hcL

/-- A class on a support is the restriction of a class on an open
neighborhood, via the actual nested relative chain map. -/
theorem class_neighborhood [T2Space X] (K : Set X) (z : H (relativeComplex X Kᶜ) n) :
    ∃ (U : Set X) (ho : IsOpen U) (hKU : K ⊆ U)
      (w : H (relativeComplex X Uᶜ) n),
      mapH (tripleRightChains X Uᶜ Kᶜ (Set.compl_subset_compl.mpr hKU)) n w = z := by
  obtain ⟨c,hc,rfl⟩ := absClass_surj X Kᶜ n z
  obtain ⟨U,ho,hKU,hw⟩ := cycle_neighborhood X n K c hc
  exact ⟨U,ho,hKU,absClass X Uᶜ n c hw,absClass_restriction X Uᶜ n Kᶜ _ c hw⟩

/-- Actual point vanishing of a fixed absolute chain's relative class
holds on a neighborhood of the point, with the very same boundary lift. -/
theorem point_null_neighborhood [T2Space X] (p : X)
    (c : (absC X).X (n+1)) (hc : abBoundary X n c ∈ imageSub X ({p}ᶜ) n)
    (hz : absClass X ({p}ᶜ) n c hc = 0) :
    ∃ (U : Set X) (_ : IsOpen U) (_ : p ∈ U)
      (hU : abBoundary X n c ∈ imageSub X Uᶜ n), absClass X Uᶜ n c hU = 0 := by
  obtain ⟨U,ho,hp,hU⟩ := point_away_open X n p (abBoundary X n c) hc
  obtain ⟨b,hb⟩ := (absClass_null_iff X ({p}ᶜ) n c hc).mp hz
  obtain ⟨V,hV,hpV,hbV⟩ := point_away_open X (n+1) p
    (c - (absC X).d (n+2) (n+1) b) hb
  have hU' : Uᶜ ⊆ (U ∩ V)ᶜ := fun x hx h => hx h.1
  have hV' : Vᶜ ⊆ (U ∩ V)ᶜ := fun x hx h => hx h.2
  have hcycle := nestedImages X Uᶜ (U ∩ V)ᶜ hU' n hU
  exact ⟨U ∩ V,ho.inter hV,⟨hp,hpV⟩,hcycle,
    (absClass_null_iff X (U ∩ V)ᶜ n c hcycle).mpr
      ⟨b,nestedImages X Vᶜ (U ∩ V)ᶜ hV' (n+1) hbV⟩⟩

#print axioms relCycle_iff
#print axioms absCycle
#print axioms absClass
#print axioms absClass_surj
#print axioms absClass_restriction
#print axioms absClass_null_iff
#print axioms cycle_neighborhood
#print axioms class_neighborhood
#print axioms point_null_neighborhood
end
end WST.Hodge.CompactRelativeWitness
