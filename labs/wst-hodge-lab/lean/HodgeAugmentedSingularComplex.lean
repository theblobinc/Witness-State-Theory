import HodgeSingularPointCup
import HodgeRelativeSingularCohomology
/-! Actual shifted augmented integral singular chain complex D(T).
The degree-zero term is ℤ, degree n+1 is genuine singular C_n(T).
The bottom boundary is the actual all-one augmentation; its composition
with the ordinary first boundary is zero. Actual continuous maps
commute with augmentation and give chain maps fixing the bottom.
Contractibility, prism compatibility and relative exactness are separate. -/
namespace WST.Hodge.AugmentedSingularComplex
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open scoped Simplicial
open WST.Hodge.SingularAlexanderWhitney (Coeff Chains singularSet generator)
open WST.Hodge.SingularCapDifferential (boundary)
open WST.Hodge.SingularPointCup (pointCochain pointCochain_generator pointDifference pointDifference_eval)
open WST.Hodge.RelativeSingularCohomology (absC singularF)
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def augmentation (T : TopCat.{0}) : (absC T).X 0 ⟶ Coeff :=
  pointCochain T (fun _ => 1)

theorem augmentation_generator (T : TopCat.{0}) (s : (singularSet T).obj (Opposite.op (SimplexCategory.mk 0))) :
    augmentation T (generator T s)=1 :=
  pointCochain_generator T (fun _ => 1) s

theorem augmentation_boundary (T : TopCat.{0}) :
    (absC T).d 1 0 ≫ augmentation T=0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change pointDifference T (fun _ => 1) (generator T s)=0
  rw [pointDifference_eval]
  norm_num

theorem augmentation_natural {T U : TopCat.{0}} (f : T ⟶ U) :
    (singularF.map f).f 0 ≫ augmentation U=augmentation T := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  let t := (TopCat.toSSet.map f).app (Opposite.op (SimplexCategory.mk 0)) s
  have h : (singularF.map f).f 0 (generator T s)=generator U t :=
    congrArg (fun g : Coeff ⟶ Chains U 0 => g (1 : ℤ))
      (SSet.ι_chainComplexMap_f (X := singularSet T) (Y := singularSet U)
        (f := TopCat.toSSet.map f) (R := Coeff) s)
  change augmentation U ((singularF.map f).f 0 (generator T s))=augmentation T (generator T s)
  exact (congrArg (fun x : Chains U 0 => augmentation U x) h).trans
    ((augmentation_generator U t).trans (augmentation_generator T s).symm)

def augObj (T : TopCat.{0}) (n : ℕ) : ModuleCat.{0} ℤ :=
  match n with
  | 0 => Coeff
  | k+1 => (absC T).X k

def augD (T : TopCat.{0}) (i j : ℕ) : augObj T i ⟶ augObj T j :=
  match j with
  | 0 => match i with
    | 0 => 0
    | 1 => augmentation T
    | k+2 => 0
  | l+1 => match i with
    | 0 => 0
    | k+1 => (absC T).d k l

theorem augD_shape (T : TopCat.{0}) (i j : ℕ)
    (h : ¬ (ComplexShape.down ℕ).Rel i j) : augD T i j=0 := by
  cases i with
  | zero => cases j <;> rfl
  | succ i =>
    cases j with
    | zero =>
      cases i with
      | zero => exact False.elim (h rfl)
      | succ i => rfl
    | succ j =>
      exact (absC T).shape i j (by
        intro he
        change j+1=i at he
        apply h
        change j+1+1=i+1
        omega)

def augmented (T : TopCat.{0}) : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X := augObj T
  d := augD T
  shape := augD_shape T
  d_comp_d' i j k hi hj := by
    change j+1=i at hi
    change k+1=j at hj
    subst i
    subst j
    cases k with
    | zero => exact augmentation_boundary T
    | succ k => exact (absC T).d_comp_d (k+2) (k+1) k

def augMapComponent {T U : TopCat.{0}} (f : T ⟶ U) (n : ℕ) :
    augObj T n ⟶ augObj U n :=
  match n with
  | 0 => 𝟙 Coeff
  | k+1 => (singularF.map f).f k

def augMap {T U : TopCat.{0}} (f : T ⟶ U) : augmented T ⟶ augmented U where
  f := augMapComponent f
  comm' i j h := by
    change j+1=i at h
    subst i
    cases j with
    | zero =>
      change (singularF.map f).f 0 ≫ augmentation U=augmentation T ≫ 𝟙 Coeff
      rw [Category.comp_id,augmentation_natural]
    | succ j => exact (singularF.map f).comm (j+1) j

theorem augObj_zero (T : TopCat.{0}) : (augmented T).X 0=Coeff := rfl
theorem augObj_succ (T : TopCat.{0}) (n : ℕ) :
    (augmented T).X (n+1)=(absC T).X n := rfl
theorem augD_one_zero (T : TopCat.{0}) :
    (augmented T).d 1 0=augmentation T := rfl
theorem augD_succ_succ (T : TopCat.{0}) (i j : ℕ) :
    (augmented T).d (i+1) (j+1)=(absC T).d i j := rfl
theorem augMap_zero {T U : TopCat.{0}} (f : T ⟶ U) :
    (augMap f).f 0=𝟙 Coeff := rfl
theorem augMap_succ {T U : TopCat.{0}} (f : T ⟶ U) (n : ℕ) :
    (augMap f).f (n+1)=(singularF.map f).f n := rfl

#print axioms augmentation_generator
#print axioms augmentation_boundary
#print axioms augmentation_natural
#print axioms augD_shape
#print axioms augmented
#print axioms augMap
#print axioms augObj_zero
#print axioms augObj_succ
#print axioms augD_one_zero
#print axioms augD_succ_succ
#print axioms augMap_zero
#print axioms augMap_succ
end
end WST.Hodge.AugmentedSingularComplex
