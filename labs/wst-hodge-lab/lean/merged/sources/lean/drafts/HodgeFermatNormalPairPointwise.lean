import HodgeFermatNormalDeformation

/-! Explicit actual local pair maps to/from the normal fibre. Projection
and inclusion are continuous, preserve the marked complements, and have
one strict inverse and one inverse up to the qualified pair deformation.
No induced relative homology isomorphism is asserted here. -/
namespace WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatHyperplaneSquare WST.Hodge.FermatCommonSurface
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalDeformation
open Set Function Topology Metric
noncomputable section

abbrev NormalBall (e : ℝ) := {n : Normal // n ∈ Metric.ball (0 : Normal) e}

def projectNormal (c : Tangent) (e : ℝ) (w : LocalBox c e) : NormalBall e :=
  ⟨w.val.2,w.property.2⟩

def includeNormal (c : Tangent) (e : ℝ) (he : 0 < e) (n : NormalBall e) :
    LocalBox c e :=
  ⟨(c,n.val),by exact ⟨Metric.mem_ball_self he,n.property⟩⟩

theorem projectNormal_continuous (c : Tangent) (e : ℝ) :
    Continuous (projectNormal c e) :=
  (continuous_snd.comp continuous_subtype_val).subtype_mk _

theorem includeNormal_continuous (c : Tangent) (e : ℝ) (he : 0 < e) :
    Continuous (includeNormal c e he) :=
  (continuous_const.prodMk continuous_subtype_val).subtype_mk _

theorem project_include (c : Tangent) (e : ℝ) (he : 0 < e) (n : NormalBall e) :
    projectNormal c e (includeNormal c e he n) = n := by
  apply Subtype.ext
  rfl

theorem include_project (c : Tangent) (e : ℝ) (he : 0 < e) (w : LocalBox c e) :
    includeNormal c e he (projectNormal c e w) = boxContract c e timeOne w := by
  apply Subtype.ext
  apply Prod.ext
  · exact (boxContract_one c e w).symm
  · rfl

theorem box_projection_complement (c : Tangent) (e : ℝ) (w : LocalBox c e) :
    (projectNormal c e w).val ≠ 0 ↔ w.val.2 ≠ 0 := Iff.rfl

theorem box_inclusion_complement (c : Tangent) (e : ℝ) (he : 0 < e) (n : NormalBall e) :
    (includeNormal c e he n).val.2 ≠ 0 ↔ n.val ≠ 0 := Iff.rfl

section ActualPair
variable {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))

def actualProject (p : ActualBox hjk ha h0 h1 c e) : NormalBall e :=
  projectNormal c e (boxHomeomorph hjk ha h0 h1 c e hs p)

def actualInclude (he : 0 < e) (n : NormalBall e) : ActualBox hjk ha h0 h1 c e :=
  (boxHomeomorph hjk ha h0 h1 c e hs).symm (includeNormal c e he n)

theorem actualProject_continuous :
    Continuous (actualProject hjk ha h0 h1 c e hs) :=
  (projectNormal_continuous c e).comp (boxHomeomorph hjk ha h0 h1 c e hs).continuous

theorem actualInclude_continuous (he : 0 < e) :
    Continuous (actualInclude hjk ha h0 h1 c e hs he) :=
  (boxHomeomorph hjk ha h0 h1 c e hs).symm.continuous.comp
    (includeNormal_continuous c e he)

theorem actual_projection_complement (p : ActualBox hjk ha h0 h1 c e) :
    (actualProject hjk ha h0 h1 c e hs p).val ≠ 0 ↔ p.val.val ∉ commonZero := by
  change (boxHomeomorph hjk ha h0 h1 c e hs p).val.2 ≠ 0 ↔ p.val.val ∉ commonZero
  exact not_congr (box_map_of_pairs hjk ha h0 h1 c e hs p).symm

theorem actual_inclusion_complement (he : 0 < e) (n : NormalBall e) :
    (actualInclude hjk ha h0 h1 c e hs he n).val.val ∉ commonZero ↔ n.val ≠ 0 := by
  rw [not_congr (box_map_of_pairs hjk ha h0 h1 c e hs _), actualInclude,
    Homeomorph.apply_symm_apply]
  exact box_inclusion_complement c e he n

theorem actual_project_include (he : 0 < e) (n : NormalBall e) :
    actualProject hjk ha h0 h1 c e hs (actualInclude hjk ha h0 h1 c e hs he n) = n := by
  rw [actualProject, actualInclude, Homeomorph.apply_symm_apply, project_include]

theorem actual_include_project (he : 0 < e) (p : ActualBox hjk ha h0 h1 c e) :
    actualInclude hjk ha h0 h1 c e hs he (actualProject hjk ha h0 h1 c e hs p) =
      actualContract hjk ha h0 h1 c e hs timeOne p := by
  unfold actualInclude actualProject actualContract
  rw [include_project]

theorem actual_contract_fixes_inclusion (he : 0 < e) (t : Time) (n : NormalBall e) :
    actualContract hjk ha h0 h1 c e hs t (actualInclude hjk ha h0 h1 c e hs he n) =
      actualInclude hjk ha h0 h1 c e hs he n := by
  unfold actualContract actualInclude
  rw [Homeomorph.apply_symm_apply]
  rw [boxContract_fixed_fibre c e t (includeNormal c e he n) rfl]

theorem actual_contract_endpoint_zero (p : ActualBox hjk ha h0 h1 c e) :
    actualContract hjk ha h0 h1 c e hs timeZero p = p :=
  actualContract_zero hjk ha h0 h1 c e hs p

theorem actual_contract_complement (t : Time) (p : ActualBox hjk ha h0 h1 c e) :
    (actualContract hjk ha h0 h1 c e hs t p).val.val ∉ commonZero ↔
      p.val.val ∉ commonZero :=
  not_congr (actualContract_pair hjk ha h0 h1 c e hs t p)

end ActualPair

#print axioms projectNormal_continuous
#print axioms includeNormal_continuous
#print axioms project_include
#print axioms include_project
#print axioms actualProject_continuous
#print axioms actualInclude_continuous
#print axioms actual_projection_complement
#print axioms actual_inclusion_complement
#print axioms actual_project_include
#print axioms actual_include_project
#print axioms actual_contract_fixes_inclusion
#print axioms actual_contract_endpoint_zero
#print axioms actual_contract_complement
end
end WST.Hodge.FermatNormalPairPointwise
