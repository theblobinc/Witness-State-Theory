import HodgeCompactRelativeWitness
import HodgeCompactConvexRefinement
import HodgeFiniteSupportGluing

/-! Actual compact support detection and above-top vanishing from the
compact convex support property. Finite singular-chain witnesses give
open support neighborhoods; finite closed-ball refinement and the
actual finite-union gluing theorem remove the convexity restriction.
The only remaining input is Good on compact convex pieces. -/
namespace WST.Hodge.ArbitraryCompactSupport
open CategoryTheory Set Metric
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.SupportHomologyGluing WST.Hodge.FiniteSupportGluing
open WST.Hodge.CompactRelativeWitness WST.Hodge.CompactConvexRefinement
noncomputable section

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
abbrev X (E : Type) [TopologicalSpace E] := TopCat.of E
local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

def ballList {K : Set E} (r : K → ℝ) (s : Finset K) : List (Set (X E)) :=
  s.toList.map (fun x => closedBall x.val (r x))

theorem mem_unionList (ls : List (Set (X E))) (y : E) :
    y ∈ unionList (X E) ls ↔ ∃ L ∈ ls, y ∈ L := by
  induction ls with
  | nil => simp [unionList]
  | cons L ls ih =>
    simp only [unionList,mem_union,ih,List.mem_cons]
    aesop

theorem ballList_union {K : Set E} (r : K → ℝ) (s : Finset K) :
    unionList (X E) (ballList r s) = ⋃ x ∈ s, closedBall x.val (r x) := by
  ext y
  rw [mem_unionList]
  constructor
  · rintro ⟨L,hL,hy⟩
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hL
    exact mem_iUnion.mpr ⟨x,mem_iUnion.mpr ⟨by simpa using hx,hy⟩⟩
  · intro hy
    obtain ⟨x,hx⟩ := mem_iUnion.mp hy
    obtain ⟨hs,hy'⟩ := mem_iUnion.mp hx
    exact ⟨closedBall x.val (r x),List.mem_map.mpr ⟨x,by simpa using hs,rfl⟩,hy'⟩

variable (D : ℕ) (pc : ∀ K : Set E, IsCompact K → Convex ℝ K → Good (X E) D K)

include pc in
theorem ballUnion_good {K : Set E} (r : K → ℝ) (s : Finset K) :
    Good (X E) D (⋃ x ∈ s, closedBall x.val (r x)) := by
  rw [← ballList_union r s]
  apply finite_good (X E) D (fun K => IsCompact K ∧ Convex ℝ K)
  · exact fun K h => h.1.isClosed
  · exact fun K L hK hL => ⟨hK.1.inter hL.1,hK.2.inter hL.2⟩
  · exact fun K h => pc K h.1 h.2
  · intro L hL
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hL
    exact ⟨isCompact_closedBall _ _,convex_closedBall _ _⟩

include pc in
theorem compact_above_vanish (K : Set E) (hK : IsCompact K)
    (n : ℕ) (hn : D < n) (z : supportH (X E) K n) : z = 0 := by
  obtain ⟨c,hc,rfl⟩ := absClass_surj (X E) Kᶜ n z
  obtain ⟨U,ho,hKU,hU⟩ := cycle_neighborhood (X E) n K c hc
  obtain ⟨r,s,hr,hs,_,_,hKL⟩ := finiteConvexRefinement K hK (fun _ => U) (fun _ => ho) (fun x => hKU x.property)
  let L : Set E := ⋃ x ∈ s, closedBall x.val (r x)
  have hLU : L ⊆ U := by
    intro y hy
    obtain ⟨x,hx⟩ := mem_iUnion.mp hy
    obtain ⟨_,hy'⟩ := mem_iUnion.mp hx
    exact hs x hy'
  have hL := nestedImages (X E) Uᶜ Lᶜ (compl_subset_compl.mpr hLU) n hU
  have hzero := (ballUnion_good D pc r s).1 n hn (absClass (X E) Lᶜ n c hL)
  rw [← absClass_restriction (X E) Lᶜ n Kᶜ (compl_subset_compl.mpr hKL) c hL,
    hzero,map_zero]

include pc in
theorem compact_point_detection (K : Set E) (hK : IsCompact K)
    (z : supportH (X E) K D) (hz : ∀ x (hx : x ∈ K), pointRestr (X E) hx D z = 0) :
    z = 0 := by
  classical
  obtain ⟨c,hc,rfl⟩ := absClass_surj (X E) Kᶜ D z
  obtain ⟨U,ho,hKU,hU⟩ := cycle_neighborhood (X E) D K c hc
  have hp (x : K) : ∃ (V : Set E) (_ : IsOpen V) (_ : x.val ∈ V)
      (hV : abBoundary (X E) D c ∈ imageSub (X E) Vᶜ D),
      absClass (X E) Vᶜ D c hV = 0 := by
    have hh := nestedImages (X E) Kᶜ ({x.val} : Set E)ᶜ
      (compl_subset_compl.mpr (singleton_subset_iff.mpr x.property)) D hc
    have hz' : absClass (X E) ({x.val} : Set E)ᶜ D c hh = 0 :=
      hz x.val x.property
    exact point_null_neighborhood (X E) D x.val c hh hz'
  choose V hvOpen hvPoint hvCycle hvNull using hp
  obtain ⟨r,s,hr,hs,_,_,hKL⟩ := finiteConvexRefinement K hK (fun x => V x ∩ U)
    (fun x => (hvOpen x).inter ho) (fun x => ⟨hvPoint x,hKU x.property⟩)
  let L : Set E := ⋃ x ∈ s, closedBall x.val (r x)
  have hLU : L ⊆ U := by
    intro y hy
    obtain ⟨x,hx⟩ := mem_iUnion.mp hy
    obtain ⟨_,hy'⟩ := mem_iUnion.mp hx
    exact (hs x hy').2
  have hL := nestedImages (X E) Uᶜ Lᶜ (compl_subset_compl.mpr hLU) D hU
  let a := absClass (X E) Lᶜ D c hL
  have hzero : a = 0 := by
    apply (ballUnion_good D pc r s).2
    intro y hy
    obtain ⟨x,hx⟩ := mem_iUnion.mp hy
    obtain ⟨hxS,hyB⟩ := mem_iUnion.mp hx
    let B := closedBall x.val (r x)
    have hBL : B ⊆ L := fun z hz => mem_iUnion.mpr ⟨x,mem_iUnion.mpr ⟨hxS,hz⟩⟩
    have hBV : B ⊆ V x := fun z hz => (hs x hz).1
    have hB := nestedImages (X E) (V x)ᶜ Bᶜ (compl_subset_compl.mpr hBV) D (hvCycle x)
    have hrestr : restr (X E) hBL D a = absClass (X E) Bᶜ D c hB := rfl
    have hbzero : absClass (X E) Bᶜ D c hB = 0 := by
      rw [← absClass_restriction (X E) (V x)ᶜ D Bᶜ (compl_subset_compl.mpr hBV) c (hvCycle x),
        hvNull x,map_zero]
    rw [← pointRestr_comp (X E) hBL hyB D a,hrestr,hbzero,map_zero]
  change absClass (X E) Kᶜ D c hc = 0
  rw [← absClass_restriction (X E) Lᶜ D Kᶜ (compl_subset_compl.mpr hKL) c hL]
  change restr (X E) hKL D a = 0
  rw [hzero,map_zero]

include pc in
theorem compact_good (K : Set E) (hK : IsCompact K) : Good (X E) D K :=
  ⟨fun n hn z => compact_above_vanish D pc K hK n hn z,
    fun z hz => compact_point_detection D pc K hK z hz⟩

#print axioms mem_unionList
#print axioms ballList_union
#print axioms ballUnion_good
#print axioms compact_above_vanish
#print axioms compact_point_detection
#print axioms compact_good
end
end WST.Hodge.ArbitraryCompactSupport
