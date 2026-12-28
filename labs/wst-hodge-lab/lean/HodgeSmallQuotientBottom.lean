import HodgeSmallQuotientFreeCore
import HodgeActualSmallQuotientContraction

/-! The actual small singular quotient is zero in degree zero whenever
U,V cover T as sets. No openness, mesh or positive-degree acyclicity is
asserted. In particular the actual bottom differential is surjective. -/
noncomputable section
namespace WST.Hodge.SmallQuotientBottom
open CategoryTheory Limits AlgebraicTopology Convexity
open WST.Hodge.SmallQuotientFreeCore
open WST.Hodge.RelativeSingularCohomology
open scoped Simplicial

variable (T : TopCat.{0}) (A U V : Set T)

theorem standardZero_single (w : StdSimplex ℝ (Fin 1)) :
    w = StdSimplex.single (R := ℝ) (0 : Fin 1) := by
  let : Subsingleton (Fin (0+1)) := ⟨fun a b => (Fin.eq_zero a).trans (Fin.eq_zero b).symm⟩
  apply StdSimplex.ext
  apply Finsupp.ext
  intro i
  have hi : i = 0 := Fin.eq_zero i
  subst i
  exact (StdSimplex.weights_apply_eq_one w (0 : Fin 1)).trans (by simp)

theorem representative_postcomp {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ)
    (s : (TopCat.toSSet.obj X) _⦋n⦌) :
    TopCat.toSSetObjEquiv Y (Opposite.op (SimplexCategory.mk n))
      ((TopCat.toSSet.map f).app (Opposite.op (SimplexCategory.mk n)) s) =
    f.hom.comp (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s) := by
  ext w : 1
  rfl

/-- The actual simplex comes from a subspace if its representative is
supported there. Tested using the genuine continuous-map equivalence. -/
theorem inside_of_support (S : Set T) (n : ℕ) (σ : ambientSSet T _⦋n⦌)
    (hs : ∀ w, TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n)) σ w ∈ S) :
    inside T S n σ := by
  let repr := TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n)) σ
  let lift : C(StdSimplex ℝ (Fin (n+1)), TopCat.of S) :=
    ⟨fun w => ⟨repr w, hs w⟩, repr.continuous.subtype_mk _⟩
  refine ⟨(TopCat.toSSetObjEquiv (TopCat.of S) (Opposite.op (SimplexCategory.mk n))).symm lift, ?_⟩
  apply (TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n))).injective
  change TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n))
    ((TopCat.toSSet.map (inclusion T S)).app (Opposite.op (SimplexCategory.mk n))
      ((TopCat.toSSetObjEquiv (TopCat.of S) (Opposite.op (SimplexCategory.mk n))).symm lift)) = repr
  rw [representative_postcomp, Equiv.apply_symm_apply]
  ext w : 1
  rfl

variable (hcover : ∀ t : T, t ∈ U ∨ t ∈ V)

include hcover in
theorem zeroSimplex_excluded (σ : ambientSSet T _⦋0⦌) :
    excluded T A U V 0 σ := by
  let repr := TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk 0)) σ
  rcases hcover (repr (StdSimplex.single (R := ℝ) (0 : Fin 1))) with hu | hv
  · exact Or.inr (Or.inl (inside_of_support T U 0 σ (fun w => by
      change repr w ∈ U
      rw [standardZero_single w]
      exact hu)))
  · exact Or.inr (Or.inr (inside_of_support T V 0 σ (fun w => by
      change repr w ∈ V
      rw [standardZero_single w]
      exact hv)))

include hcover in
theorem quotientMap_zero_degree : quotientMap T A U V 0 = 0 := by
  apply SSet.chainComplex_hom_ext
  intro σ
  change generator T 0 σ ≫ quotientMap T A U V 0 = generator T 0 σ ≫ 0
  rw [quotient_kills_excluded_generator T A U V 0 σ (zeroSimplex_excluded T A U V hcover σ),
    comp_zero]

include hcover in
theorem quotientZero_value (x : quotientObj T A U V 0) : x = 0 := by
  obtain ⟨y,rfl⟩ := (denominator T A U V 0).mkQ_surjective x
  exact congrArg (fun f : (absC T).X 0 ⟶ quotientObj T A U V 0 => f y)
    (quotientMap_zero_degree T A U V hcover)

include hcover in
theorem quotientZero_isZero : IsZero (quotientObj T A U V 0) := by
  apply (IsZero.iff_id_eq_zero _).mpr
  apply ModuleCat.hom_ext
  exact DFunLike.ext _ _ (fun x => quotientZero_value T A U V hcover x)

include hcover in
theorem actual_bottom_surjective :
    Function.Surjective ((quotientComplex T A U V).d 1 0) := by
  intro x
  refine ⟨0, ?_⟩
  exact (quotientZero_value T A U V hcover ((quotientComplex T A U V).d 1 0 0)).trans
    (quotientZero_value T A U V hcover x).symm

#print axioms standardZero_single
#print axioms representative_postcomp
#print axioms inside_of_support
#print axioms zeroSimplex_excluded
#print axioms quotientMap_zero_degree
#print axioms quotientZero_value
#print axioms quotientZero_isZero
#print axioms actual_bottom_surjective
end WST.Hodge.SmallQuotientBottom
