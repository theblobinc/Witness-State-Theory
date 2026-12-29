import HodgeAugmentedPointContraction
import HodgeAugmentedSingularHomotopy
/-! Actual augmented singular homology vanishes for a nonempty space
whose identity is joined to an actual constant point map by the
genuine ordinary singular chain homotopy. The constant actual map
factors through the explicit augmented point contraction, and the
qualified shift of the supplied homotopy gives a genuine categorical
Homotopy id→0 on D(T). This is an exact reusable conditional wrapper
for actual geometric contractions supplied independently. -/
namespace WST.Hodge.AugmentedContractibleSpace
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology (singularF)
open WST.Hodge.AugmentedSingularComplex (augmented augMap augMap_zero augMap_succ)
open WST.Hodge.AugmentedPointBasis (point)
open WST.Hodge.AugmentedPointContraction (pointContraction)
open WST.Hodge.AugmentedSingularHomotopy (augHomotopy)
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def collapsePoint (T : TopCat.{0}) : T ⟶ point :=
  TopCat.ofHom (ContinuousMap.const _ PUnit.unit)

def choosePoint (T : TopCat.{0}) (p : T) : point ⟶ T :=
  TopCat.ofHom (ContinuousMap.const _ p)

def constantAt (T : TopCat.{0}) (p : T) : T ⟶ T :=
  TopCat.ofHom (ContinuousMap.const _ p)

theorem constantAt_factor (T : TopCat.{0}) (p : T) :
    constantAt T p=collapsePoint T ≫ choosePoint T p := by
  ext x
  rfl

private theorem aug_id (T : TopCat.{0}) : augMap (𝟙 T)=𝟙 (augmented T) := by
  apply HomologicalComplex.hom_f_injective
  funext n
  cases n with
  | zero => rfl
  | succ n =>
    change (singularF.map (𝟙 T)).f n=𝟙 _
    exact congrArg (fun k : singularF.obj T ⟶ singularF.obj T => k.f n)
      (singularF.map_id T)

private theorem aug_comp {T U V : TopCat.{0}} (f : T ⟶ U) (g : U ⟶ V) :
    augMap (f ≫ g)=augMap f ≫ augMap g := by
  apply HomologicalComplex.hom_f_injective
  funext n
  cases n with
  | zero =>
    change 𝟙 _=𝟙 _ ≫ 𝟙 _
    rw [Category.id_comp]
  | succ n =>
    change (singularF.map (f ≫ g)).f n=(singularF.map f).f n ≫ (singularF.map g).f n
    rw [Functor.map_comp]
    rfl

def constantAugNull (T : TopCat.{0}) (p : T) :
    Homotopy (augMap (constantAt T p)) 0 := by
  have hf : augMap (constantAt T p)=augMap (collapsePoint T) ≫ augMap (choosePoint T p) := by
    rw [constantAt_factor]
    exact aug_comp _ _
  have hp := (pointContraction.compLeft (augMap (collapsePoint T))).compRight (augMap (choosePoint T p))
  exact (Homotopy.ofEq (hf.trans (by rw [Category.comp_id]))).trans
    (hp.trans (Homotopy.ofEq (by rw [comp_zero,zero_comp])))

def augmentedContraction (T : TopCat.{0}) (p : T)
    (h : Homotopy (singularF.map (𝟙 T)) (singularF.map (constantAt T p))) :
    Homotopy (𝟙 (augmented T)) 0 :=
  (Homotopy.ofEq (aug_id T).symm).trans ((augHomotopy h).trans (constantAugNull T p))

theorem augmentedHomology_isZero (T : TopCat.{0}) (p : T)
    (h : Homotopy (singularF.map (𝟙 T)) (singularF.map (constantAt T p))) (n : ℕ) :
    IsZero ((augmented T).homology n) := by
  apply (IsZero.iff_id_eq_zero _).mpr
  simpa using (augmentedContraction T p h).homologyMap_eq n

#print axioms constantAt_factor
#print axioms constantAugNull
#print axioms augmentedContraction
#print axioms augmentedHomology_isZero
end
end WST.Hodge.AugmentedContractibleSpace
