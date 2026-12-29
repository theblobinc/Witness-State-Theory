import HodgeProjectiveHomologyDual

/-! The actual projective homology/cohomology dual isomorphism is the
canonical evaluation pairing: applying it to an actual cochain cycle
class and actual chain cycle class is literal cochain evaluation.
The proof uses the categorical homology-map naturality and eliminates
the chosen homology-section difference using a genuine boundary. -/
namespace WST.Hodge.ProjectiveCohomologyEvaluation
open CategoryTheory Limits
open WST.Hodge.ModuleCatConnecting WST.Hodge.ProjectiveHomologySplitting
open WST.Hodge.ProjectiveHomologyDual WST.Hodge.SmallRelativeIntegralCochains
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

variable (C : ZChain.{0})
variable (hC : ∀ n, Module.Projective ℤ (C.X n))
variable (hH : ∀ n, Module.Projective ℤ (C.homology n))
abbrev D := dualComplex C
abbrev D0 := dualComplex (zeroHomologyComplex C)

theorem dualZero_class (n : ℕ) :
    (D0 C).homologyπ n ≫ (dualZeroHomologyIso C n).hom = (D0 C).iCycles n := by
  change (D0 C).homologyπ n ≫
    (((D0 C).isoHomologyπ ((ComplexShape.up ℕ).prev n) n rfl (precomp_zero _ _)).inv ≫
    ((D0 C).iCyclesIso n ((ComplexShape.up ℕ).next n) rfl (precomp_zero _ _)).hom) = _
  rw [← Category.assoc]
  have hs := ((D0 C).isoHomologyπ ((ComplexShape.up ℕ).prev n) n rfl
    (precomp_zero _ _)).hom_inv_id
  change (D0 C).homologyπ n ≫
    ((D0 C).isoHomologyπ ((ComplexShape.up ℕ).prev n) n rfl (precomp_zero _ _)).inv =
    𝟙 _ at hs
  rw [hs,Category.id_comp]
  rfl

theorem dualIso_class (n : ℕ) :
    (D C).homologyπ n ≫ (actualCohomologyDualIso C hC hH n).hom =
      (D C).iCycles n ≫ precomp ((includeHomology C hH).f n) := by
  change (D C).homologyπ n ≫
    (HomologicalComplex.homologyMap (dualMap (includeHomology C hH)) n ≫
      (dualZeroHomologyIso C n).hom) = _
  rw [← Category.assoc,HomologicalComplex.homologyπ_naturality,Category.assoc,
    dualZero_class]
  exact HomologicalComplex.cyclesMap_i (dualMap (includeHomology C hH)) n

def cycleCochain (n : ℕ) (φ : (D C).cycles n) : C.X n →ₗ[ℤ] ℤ :=
  (D C).iCycles n φ

theorem dualIso_eval_section (n : ℕ) (φ : (D C).cycles n) (x : C.homology n) :
    (actualCohomologyDualIso C hC hH n).hom ((D C).homologyπ n φ) x =
      cycleCochain C n φ (C.iCycles n (homologySection C hH n x)) := by
  have h := congrArg (fun f : (D C).cycles n ⟶ dualObj (C.homology n) => f φ x)
    (dualIso_class C hC hH n)
  exact h

theorem cocycle_kills_actual_boundary (n : ℕ) (φ : (D C).cycles n) (y : C.X (n+1)) :
    cycleCochain C n φ (C.d (n+1) n y) = 0 := by
  have h := congrArg (fun f : (D C).cycles n ⟶ (D C).X (n+1) =>
    (show C.X (n+1) →ₗ[ℤ] ℤ from f φ) y)
    ((D C).iCycles_d n (n+1))
  exact h

include hC in
theorem section_cycle_difference_boundary (n : ℕ) (z : C.cycles n) :
    ∃ y : C.X (n+1), C.d (n+1) n y =
      C.iCycles n z-C.iCycles n (homologySection C hH n (C.homologyπ n z)) := by
  let b := boundaryProjector C hH n z
  let y := boundarySection C n (projective_boundaries_all C hC hH n) b
  have hq := congrArg Subtype.val
    (boundarySection_spec C n (projective_boundaries_all C hC hH n) b)
  change C.toCycles (n+1) n y =
      z-homologySection C hH n (C.homologyπ n z) at hq
  have hd := congrArg (fun f : C.X (n+1) ⟶ C.X n => f y) (C.toCycles_i (n+1) n)
  change C.iCycles n (C.toCycles (n+1) n y) = C.d (n+1) n y at hd
  refine ⟨y,?_⟩
  rw [← hd,hq,map_sub]

theorem actualCohomologyDual_eval (n : ℕ) (φ : (D C).cycles n) (z : C.cycles n) :
    (actualCohomologyDualIso C hC hH n).hom ((D C).homologyπ n φ)
      (C.homologyπ n z) = cycleCochain C n φ (C.iCycles n z) := by
  rw [dualIso_eval_section]
  obtain ⟨y,hy⟩ := section_cycle_difference_boundary C hC hH n z
  have h := cocycle_kills_actual_boundary C n φ y
  rw [hy] at h
  have hh : cycleCochain C n φ (C.iCycles n z) -
      cycleCochain C n φ (C.iCycles n (homologySection C hH n (C.homologyπ n z))) = 0 :=
    (map_sub (cycleCochain C n φ) _ _).symm.trans h
  exact (sub_eq_zero.mp hh).symm

#print axioms dualZero_class
#print axioms dualIso_class
#print axioms dualIso_eval_section
#print axioms cocycle_kills_actual_boundary
#print axioms section_cycle_difference_boundary
#print axioms actualCohomologyDual_eval
end
end WST.Hodge.ProjectiveCohomologyEvaluation
