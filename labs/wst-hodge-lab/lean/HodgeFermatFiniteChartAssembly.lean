import HodgeFiniteOrientationGluing
import HodgeFermatFiniteCompactChartCover

/-! Geometric finite chart-cover assembly on the actual compact Hausdorff
Fermat quotient. The only inputs are compact-support Good and oriented
classes within each fitted chart interior. The finite covering pieces are
the actual compact shrinking cover, not assumed. -/
namespace WST.Hodge.FermatFiniteChartAssembly
open CategoryTheory Set
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatCompactHausdorff
open WST.Hodge.FermatFiniteCompactChartCover
open WST.Hodge.SupportHomologyGluing WST.Hodge.FiniteSupportGluing WST.Hodge.FiniteOrientationGluing
noncomputable section

def ChartPiece (K : Set fermatTop) : Prop :=
  IsCompact K ∧ ∃ x : fermatTop, K ⊆ bigInterior (patch x)

theorem chartPiece_closed (K : Set fermatTop) (h : ChartPiece K) : IsClosed K := by
  letI : T2Space (↑fermatTop) := fermat_t2
  exact h.1.isClosed

theorem chartPiece_inter (K L : Set fermatTop) (hK : ChartPiece K) (hL : ChartPiece L) :
    ChartPiece (K∩L) := by
  letI : T2Space (↑fermatTop) := fermat_t2
  obtain ⟨x,hx⟩ := hK.2
  exact ⟨hK.1.inter hL.1,x,Set.inter_subset_left.trans hx⟩

theorem mem_unionList_any (X : TopCat.{0}) (ls : List (Set X)) (x : X) :
    x ∈ unionList X ls ↔ ∃ K ∈ ls, x ∈ K := by
  induction ls with
  | nil => simp [unionList]
  | cons K ls ih =>
    simp only [unionList,mem_union,ih,List.mem_cons]
    aesop

def coverList (K : Set fermatTop) (S : Finset fermatTop) : List (Set fermatTop) :=
  S.toList.map (fun x => piece (patch x) K)

theorem coverList_union (K : Set fermatTop) (S : Finset fermatTop) :
    unionList fermatTop (coverList K S) = ⋃ x ∈ S, piece (patch x) K := by
  ext y
  rw [mem_unionList_any]
  constructor
  · rintro ⟨L,hL,hy⟩
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hL
    exact mem_iUnion.mpr ⟨x,mem_iUnion.mpr ⟨by simpa using hx,hy⟩⟩
  · intro hy
    obtain ⟨x,hx⟩ := mem_iUnion.mp hy
    obtain ⟨hs,hy'⟩ := mem_iUnion.mp hx
    exact ⟨piece (patch x) K,List.mem_map.mpr ⟨x,by simpa using hs,rfl⟩,hy'⟩

theorem compact_piece_list (K : Set fermatTop) (hK : IsCompact K) :
    ∃ ls : List (Set fermatTop), (∀ L ∈ ls, ChartPiece L) ∧ unionList fermatTop ls = K := by
  obtain ⟨s,hs,hcover⟩ := finite_compact_chart_cover K hK
  refine ⟨coverList K s,?_,(coverList_union K s).trans hcover.symm⟩
  intro L hL
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hL
  exact ⟨(hs x (by simpa using hx)).1,x,(hs x (by simpa using hx)).2⟩

variable (goodLocal : ∀ K : Set fermatTop, ChartPiece K → Good fermatTop 7 K)
include goodLocal in
theorem all_compact_good (K : Set fermatTop) (hK : IsCompact K) : Good fermatTop 7 K := by
  obtain ⟨ls,hls,hcover⟩ := compact_piece_list K hK
  rw [← hcover]
  exact finite_good fermatTop 7 ChartPiece chartPiece_closed chartPiece_inter goodLocal ls hls

variable (o : ∀ x : fermatTop, supportH fermatTop ({x} : Set fermatTop) 7)
variable (orientLocal : ∀ K : Set fermatTop, ChartPiece K →
  ∃ a : supportH fermatTop K 7, Oriented fermatTop 7 o K a)
include goodLocal orientLocal in
theorem compact_oriented (K : Set fermatTop) (hK : IsCompact K) :
    ∃! a : supportH fermatTop K 7, Oriented fermatTop 7 o K a := by
  obtain ⟨ls,hls,hcover⟩ := compact_piece_list K hK
  rw [← hcover]
  exact finite_oriented fermatTop 7 o ChartPiece chartPiece_closed chartPiece_inter goodLocal ls hls
    (fun L hL => orientLocal L (hls L hL))

include goodLocal orientLocal in
theorem whole_oriented :
    ∃! a : supportH fermatTop Set.univ 7, Oriented fermatTop 7 o Set.univ a := by
  letI : CompactSpace (↑fermatTop) := fermat_compact
  exact compact_oriented goodLocal o orientLocal Set.univ isCompact_univ

#print axioms chartPiece_closed
#print axioms chartPiece_inter
#print axioms mem_unionList_any
#print axioms coverList_union
#print axioms compact_piece_list
#print axioms all_compact_good
#print axioms compact_oriented
#print axioms whole_oriented
end
end WST.Hodge.FermatFiniteChartAssembly
