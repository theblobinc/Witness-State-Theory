import HodgeCompactBoxSupport

/-! Finite compact convex refinement of a compact subset of a proper
real normed space, subordinate to assigned open point neighborhoods.
Each piece is a genuine closed ball, and the corresponding open balls
already cover the compact set. This is sufficient for finite-support
detection via compact convex Mayer–Vietoris. -/
namespace WST.Hodge.CompactConvexRefinement
open Set Metric
noncomputable section
variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

theorem smallClosedBall (x : E) (U : Set E) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ r : ℝ, 0 < r ∧ closedBall x r ⊆ U := by
  obtain ⟨e,he,hball⟩ := Metric.isOpen_iff.mp ho x hx
  refine ⟨e/2,by linarith,?_⟩
  intro y hy
  apply hball
  exact lt_of_le_of_lt (mem_closedBall.mp hy) (by linarith)

theorem finiteConvexRefinement (K : Set E) (hK : IsCompact K)
    (U : K → Set E) (ho : ∀ x, IsOpen (U x)) (hx : ∀ x : K, x.val ∈ U x) :
    ∃ (r : K → ℝ) (s : Finset K),
      (∀ x, 0 < r x) ∧
      (∀ x, closedBall x.val (r x) ⊆ U x) ∧
      K ⊆ ⋃ x ∈ s, ball x.val (r x) ∧
      IsCompact (⋃ x ∈ s, closedBall x.val (r x)) ∧
      K ⊆ ⋃ x ∈ s, closedBall x.val (r x) := by
  classical
  choose r hr hs using fun x : K => smallClosedBall x.val (U x) (ho x) (hx x)
  have hcover : K ⊆ ⋃ x : K, ball x.val (r x) := by
    intro y hy
    exact mem_iUnion.mpr ⟨⟨y,hy⟩,mem_ball_self (hr ⟨y,hy⟩)⟩
  obtain ⟨s,hcover'⟩ := hK.elim_finite_subcover (fun x : K => ball x.val (r x))
    (fun _ => isOpen_ball) hcover
  refine ⟨r,s,hr,hs,hcover',?_,?_⟩
  · exact s.isCompact_biUnion (fun x _ => isCompact_closedBall x.val (r x))
  · intro y hy
    obtain ⟨x,hx⟩ := mem_iUnion.mp (hcover' hy)
    obtain ⟨hs',hy'⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨x,mem_iUnion.mpr ⟨hs',ball_subset_closedBall hy'⟩⟩

theorem finiteConvexRefinement_piece {K : Set E} (r : K → ℝ) (x : K) :
    Convex ℝ (closedBall x.val (r x)) ∧ IsCompact (closedBall x.val (r x)) :=
  ⟨convex_closedBall _ _,isCompact_closedBall _ _⟩

#print axioms smallClosedBall
#print axioms finiteConvexRefinement
#print axioms finiteConvexRefinement_piece
end
end WST.Hodge.CompactConvexRefinement
