import HodgeAugmentedSingularComplex
import HodgeRelativePairDegreewiseExact
import HodgeModuleCatConnecting

/-! Actual augmented relative pair short exact chain sequence. The
shifted quotient has zero bottom term and actual relative chains one
degree up. At degree zero the inclusion is identity on the integer
augmentation object and projection is zero. No contractibility or
geometric rank-one assumption is supplied by this module. -/
namespace WST.Hodge.AugmentedRelativePair
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.AugmentedSingularComplex WST.Hodge.ModuleCatConnecting
noncomputable section

variable (T : TopCat.{0}) (A : Set T)

local instance relChainModule (n : ℕ) : Module ℤ (relChains T A n) :=
  Submodule.Quotient.module (imageSub T A n)

def shiftedObj (n : ℕ) : ModuleCat.{0} ℤ :=
  match n with
  | 0 => ModuleCat.of ℤ PUnit
  | k+1 => (relativeComplex T A).X k

def shiftedD (i j : ℕ) : shiftedObj T A i ⟶ shiftedObj T A j :=
  match i,j with
  | 0,_ => 0
  | _,0 => 0
  | k+1,l+1 => (relativeComplex T A).d k l

theorem shiftedD_shape (i j : ℕ) (h : ¬ (ComplexShape.down ℕ).Rel i j) :
    shiftedD T A i j = 0 := by
  cases i with
  | zero => cases j <;> rfl
  | succ i =>
    cases j with
    | zero => rfl
    | succ j =>
      exact (relativeComplex T A).shape i j (by
        intro he
        change j+1=i at he
        apply h
        change j+1+1=i+1
        omega)

def shiftedRelative : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X := shiftedObj T A
  d := shiftedD T A
  shape := shiftedD_shape T A
  d_comp_d' i j k hi hj := by
    change j+1=i at hi
    change k+1=j at hj
    subst i
    subst j
    cases k with
    | zero =>
      change (relativeComplex T A).d 1 0 ≫ (0 : (relativeComplex T A).X 0 ⟶ shiftedObj T A 0) = 0
      simp
    | succ k => exact (relativeComplex T A).d_comp_d (k+2) (k+1) k

def augInclusion : augmented (TopCat.of A) ⟶ augmented T := augMap (inclusion T A)

def augProjectionComponent (n : ℕ) :
    (augmented T).X n ⟶ (shiftedRelative T A).X n :=
  match n with
  | 0 => 0
  | k+1 => (projectionChains T A).f k

def augProjection : augmented T ⟶ shiftedRelative T A where
  f := augProjectionComponent T A
  comm' i j h := by
    change j+1=i at h
    subst i
    cases j with
    | zero =>
      change (projectionChains T A).f 0 ≫ (0 : (relativeComplex T A).X 0 ⟶ shiftedObj T A 0) =
        augmentation T ≫ (0 : (augmented T).X 0 ⟶ shiftedObj T A 0)
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro x
      change (0 : PUnit) = 0
      rfl
    | succ j => exact (projectionChains T A).comm (j+1) j

theorem augInclusion_injective (n : ℕ) : Function.Injective ((augInclusion T A).f n) := by
  cases n with
  | zero =>
    intro x y h
    exact h
  | succ n => exact inclusion_degree_injective T A n

theorem augProjection_surjective (n : ℕ) : Function.Surjective ((augProjection T A).f n) := by
  cases n with
  | zero =>
    intro x
    refine ⟨0,?_⟩
    change (0 : PUnit) = x
    exact Subsingleton.elim _ _
  | succ n => exact projection_surjective T A n

theorem augPair_exact (n : ℕ) (x : (augmented T).X n) :
    (augProjection T A).f n x = 0 ↔ ∃ y : (augmented (TopCat.of A)).X n,
      (augInclusion T A).f n y = x := by
  cases n with
  | zero =>
    constructor
    · intro _
      exact ⟨x,rfl⟩
    · intro _
      rfl
  | succ n =>
    change (projectionChains T A).f n x = 0 ↔ ∃ y : (subC T A).X n, inc T A n y = x
    change x ∈ (imageSub T A n).mkQ.ker ↔ x ∈ imageSub T A n
    rw [Submodule.ker_mkQ]

theorem augPair_zero : augInclusion T A ≫ augProjection T A = 0 := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro y
  exact (augPair_exact T A n _).mpr ⟨y,rfl⟩

def augmentedPair : ShortComplex (ChainComplex (ModuleCat.{0} ℤ) ℕ) :=
  ShortComplex.mk (augInclusion T A) (augProjection T A) (augPair_zero T A)

def shiftedHomologyIso (k : ℕ) :
    (shiftedRelative T A).homology (k+2) ≅ (relativeComplex T A).homology (k+1) := by
  let R := shiftedRelative T A
  let C := relativeComplex T A
  have hpR : (ComplexShape.down ℕ).prev (k+2) = k+3 :=
    (ComplexShape.down ℕ).prev_eq' (by rfl)
  have hnR : (ComplexShape.down ℕ).next (k+2) = k+1 :=
    (ComplexShape.down ℕ).next_eq' (by rfl)
  have hpC : (ComplexShape.down ℕ).prev (k+1) = k+2 :=
    (ComplexShape.down ℕ).prev_eq' (by rfl)
  have hnC : (ComplexShape.down ℕ).next (k+1) = k :=
    (ComplexShape.down ℕ).next_eq' (by rfl)
  exact (R.homologyIsoSc' (k+3) (k+2) (k+1) hpR hnR) ≪≫
    (C.homologyIsoSc' (k+2) (k+1) k hpC hnC).symm

def relativeAugmentedConnecting (k : ℕ)
    (hm1 : IsZero ((augmented T).homology (k+2)))
    (hm0 : IsZero ((augmented T).homology (k+1))) :
    (relativeComplex T A).homology (k+1) ≃+ (augmented (TopCat.of A)).homology (k+1) :=
  (isoAddEquiv (shiftedHomologyIso T A k).symm).trans
    (gradedConnectingIso (augInclusion T A) (augProjection T A) k
      (augInclusion_injective T A) (augProjection_surjective T A) (augPair_exact T A) hm1 hm0)

#print axioms shiftedRelative
#print axioms augProjection
#print axioms augInclusion_injective
#print axioms augProjection_surjective
#print axioms augPair_exact
#print axioms augmentedPair
#print axioms shiftedHomologyIso
#print axioms relativeAugmentedConnecting
end
end WST.Hodge.AugmentedRelativePair
