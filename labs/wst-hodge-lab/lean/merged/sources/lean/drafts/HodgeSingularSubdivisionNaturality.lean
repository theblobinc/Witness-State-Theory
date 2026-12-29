import HodgeSingularSubdivisionHomotopy
import HodgeRelativeSingularCohomology

/-! Naturality of actual integer singular subdivision and its chain
homotopy, preservation of actual subspace-chain images and their
three-way sum, and actual stability of the relative denominator. Quotient descent is separate.
No mesh, Lebesgue number, small-chain quasi-isomorphism or excision. -/

namespace WST.Hodge.SingularSubdivisionNaturality
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.AffineSubdivision WST.Hodge.AffineSubdivisionChainMap
open WST.Hodge.SingularSubdivisionMap WST.Hodge.AffineSubdivisionHomotopy
open WST.Hodge.SingularSubdivisionHomotopy WST.Hodge.RelativeSingularCohomology
noncomputable section

abbrev induced {X Y : TopCat.{0}} (f : X ⟶ Y) : chains X ⟶ chains Y :=
  singularF.map f

abbrev postSingular {X Y : TopCat.{0}} (f : X ⟶ Y) {n : ℕ}
    (s : SingularSimplex X n) : SingularSimplex Y n :=
  (TopCat.toSSet.map f).app (Opposite.op (SimplexCategory.mk n)) s

lemma postSingular_rep {X Y : TopCat.{0}} (f : X ⟶ Y) {n : ℕ}
    (s : SingularSimplex X n) :
    TopCat.toSSetObjEquiv Y (Opposite.op (SimplexCategory.mk n)) (postSingular f s) =
      f.hom.comp (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s) := by
  ext w : 1
  rfl

lemma gen_induced {X Y : TopCat.{0}} (f : X ⟶ Y) {n : ℕ}
    (s : SingularSimplex X n) :
    gen s ≫ (induced f).f n = gen (postSingular f s) := by
  change (singularSet X).ιChainComplex s ≫
    (SSet.chainComplexMap (TopCat.toSSet.map f) Coeff).f n =
      (singularSet Y).ιChainComplex (postSingular f s)
  rw [SSet.ι_chainComplexMap_f]

lemma realizeSingular_postcomp {X Y : TopCat.{0}} (f : X ⟶ Y)
    {m n : ℕ} (σ : C(Δ m, X)) (v : Tuple m n) :
    postSingular f (realizeSingular σ v) =
      realizeSingular (f.hom.comp σ) v := by
  apply (TopCat.toSSetObjEquiv Y (Opposite.op (SimplexCategory.mk n))).injective
  rw [postSingular_rep, realizeSingular_rep, realizeSingular_rep]
  ext w : 1
  rfl

theorem subdivision_postcomp {X Y : TopCat.{0}} (f : X ⟶ Y)
    {m n : ℕ} (σ : C(Δ m, X)) (v : Tuple m n) :
    subdividedChain σ n v ≫ (induced f).f n =
      subdividedChain (f.hom.comp σ) n v := by
  unfold subdividedChain
  rw [Preadditive.sum_comp]
  simp_rw [Preadditive.zsmul_comp, gen_induced, realizeSingular_postcomp]

theorem affineHomotopy_postcomp {X Y : TopCat.{0}} (f : X ⟶ Y)
    {m n : ℕ} (σ : C(Δ m, X)) (v : Tuple m n) :
    affineHomotopy σ n v ≫ (induced f).f (n+1) =
      affineHomotopy (f.hom.comp σ) n v := by
  let L : (Coeff ⟶ Ch X (n+1)) →+ (Coeff ⟶ Ch Y (n+1)) :=
    { toFun := fun g => g ≫ (induced f).f (n+1)
      map_zero' := by simp
      map_add' := by simp [Preadditive.add_comp] }
  change L (evalT n v (fun w => gen (realizeSingular σ w))) = _
  rw [evalT_map]
  have h : L ∘ (fun w : Tuple m (n+1) => gen (realizeSingular σ w)) =
      (fun w => gen (realizeSingular (f.hom.comp σ) w)) := by
    funext w
    change gen (realizeSingular σ w) ≫ (induced f).f (n+1) = _
    rw [gen_induced, realizeSingular_postcomp]
  rw [h] <;> rfl

lemma globalGenerator_natural {X Y : TopCat.{0}} (f : X ⟶ Y)
    {n : ℕ} (s : SingularSimplex X n) :
    globalGenerator n s ≫ (induced f).f n =
      globalGenerator n (postSingular f s) := by
  unfold globalGenerator
  rw [subdivision_postcomp, postSingular_rep]

lemma homotopyGenerator_natural {X Y : TopCat.{0}} (f : X ⟶ Y)
    {n : ℕ} (s : SingularSimplex X n) :
    homotopyGenerator n s ≫ (induced f).f (n+1) =
      homotopyGenerator n (postSingular f s) := by
  unfold homotopyGenerator
  rw [affineHomotopy_postcomp, postSingular_rep]

/-- Actual global subdivision commutes, degree by degree, with the
chain map induced by an arbitrary continuous map. -/
theorem subdivisionAt_natural {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) :
    subdivisionAt X n ≫ (induced f).f n =
      (induced f).f n ≫ subdivisionAt Y n := by
  apply SSet.chainComplex_hom_ext
  intro s
  change gen s ≫ (subdivisionAt X n ≫ (induced f).f n) =
    gen s ≫ ((induced f).f n ≫ subdivisionAt Y n)
  rw [← Category.assoc, gen_subdivisionAt, globalGenerator_natural,
    ← Category.assoc, gen_induced, gen_subdivisionAt]

theorem singularSubdivision_natural {X Y : TopCat.{0}} (f : X ⟶ Y) :
    singularSubdivision X ≫ induced f = induced f ≫ singularSubdivision Y := by
  apply HomologicalComplex.Hom.ext
  funext n
  exact subdivisionAt_natural f n

/-- Adjacent components of the genuine global homotopy commute with
the actual induced chain map. -/
theorem homotopyAt_natural {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) :
    homotopyAt X n ≫ (induced f).f (n+1) =
      (induced f).f n ≫ homotopyAt Y n := by
  apply SSet.chainComplex_hom_ext
  intro s
  change gen s ≫ (homotopyAt X n ≫ (induced f).f (n+1)) =
    gen s ≫ ((induced f).f n ≫ homotopyAt Y n)
  rw [← Category.assoc, gen_homotopyAt, homotopyGenerator_natural,
    ← Category.assoc, gen_induced, gen_homotopyAt]

/-- For actual subspace inclusion, subdivision preserves the range
of its induced map; no assumed abstract support predicate. -/
theorem image_subdivision_preserved (X : TopCat.{0}) (A : Set X) (n : ℕ) :
    imageSub X A n ≤ (imageSub X A n).comap (subdivisionAt X n).hom := by
  rintro x ⟨y,rfl⟩
  change subdivisionAt X n (inc X A n y) ∈ imageSub X A n
  refine ⟨subdivisionAt (TopCat.of A) n y, ?_⟩
  exact congrArg (fun g : Ch (TopCat.of A) n ⟶ Ch X n => g y)
    (subdivisionAt_natural (inclusion X A) n)

theorem image_homotopy_preserved (X : TopCat.{0}) (A : Set X) (n : ℕ) :
    imageSub X A n ≤ (imageSub X A (n+1)).comap (homotopyAt X n).hom := by
  rintro x ⟨y,rfl⟩
  change homotopyAt X n (inc X A n y) ∈ imageSub X A (n+1)
  refine ⟨homotopyAt (TopCat.of A) n y, ?_⟩
  exact congrArg (fun g : Ch (TopCat.of A) n ⟶ Ch X (n+1) => g y)
    (homotopyAt_natural (inclusion X A) n)

lemma preserved_sup {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module ℤ M] [Module ℤ N] (f : M →ₗ[ℤ] N)
    {P Q : Submodule ℤ M} {P' Q' : Submodule ℤ N}
    (hP : P ≤ P'.comap f) (hQ : Q ≤ Q'.comap f) :
    P ⊔ Q ≤ (P' ⊔ Q').comap f :=
  sup_le (hP.trans (Submodule.comap_mono le_sup_left))
    (hQ.trans (Submodule.comap_mono le_sup_right))

/-- The actual C(A)+C(U)+C(V) denominator is preserved. This
expression is exactly the degreewise sum of inclusion images. -/
theorem small_denominator_subdivision (X : TopCat.{0}) (A U V : Set X) (n : ℕ) :
    (imageSub X A n ⊔ imageSub X U n) ⊔ imageSub X V n ≤
      ((imageSub X A n ⊔ imageSub X U n) ⊔ imageSub X V n).comap (subdivisionAt X n).hom :=
  preserved_sup _ (preserved_sup _ (image_subdivision_preserved X A n)
    (image_subdivision_preserved X U n)) (image_subdivision_preserved X V n)

theorem small_denominator_homotopy (X : TopCat.{0}) (A U V : Set X) (n : ℕ) :
    (imageSub X A n ⊔ imageSub X U n) ⊔ imageSub X V n ≤
      ((imageSub X A (n+1) ⊔ imageSub X U (n+1)) ⊔ imageSub X V (n+1)).comap
        (homotopyAt X n).hom :=
  preserved_sup _ (preserved_sup _ (image_homotopy_preserved X A n)
    (image_homotopy_preserved X U n)) (image_homotopy_preserved X V n)


#print axioms postSingular_rep
#print axioms gen_induced
#print axioms realizeSingular_postcomp
#print axioms subdivision_postcomp
#print axioms affineHomotopy_postcomp
#print axioms globalGenerator_natural
#print axioms homotopyGenerator_natural
#print axioms subdivisionAt_natural
#print axioms singularSubdivision_natural
#print axioms homotopyAt_natural
#print axioms image_subdivision_preserved
#print axioms image_homotopy_preserved
#print axioms preserved_sup
#print axioms small_denominator_subdivision
#print axioms small_denominator_homotopy

end
end WST.Hodge.SingularSubdivisionNaturality
