import HodgeAugmentedSingularComplex
/-! The actual augmented singular chain complex of a point has one
genuine singular simplex in each degree. Explicit augmentation-basis
inverse maps identify every degree with ℤ; the actual adjacent
differential on its degree basis is the alternating finite sum.
The point contraction is assembled separately. -/
namespace WST.Hodge.AugmentedPointBasis
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial BigOperators
open WST.Hodge.SingularAlexanderWhitney (Coeff Chains singularSet SingularSimplex)
open WST.Hodge.SingularPointCup (pointCochain)
open WST.Hodge.RelativeSingularCohomology (absC)
open WST.Hodge.AugmentedSingularComplex (augmented augmentation augObj augD)
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

abbrev point : TopCat.{0} := TopCat.of PUnit

def pointSimplex (n : ℕ) : SingularSimplex point n :=
  (TopCat.toSSetObjEquiv point (Opposite.op (SimplexCategory.mk n))).symm
    (ContinuousMap.const _ PUnit.unit)

theorem pointSimplex_unique (n : ℕ) (s : SingularSimplex point n) : s=pointSimplex n := by
  apply (TopCat.toSSetObjEquiv point (Opposite.op (SimplexCategory.mk n))).injective
  ext x

def pointIn (n : ℕ) : Coeff ⟶ (absC point).X n :=
  (singularSet point).ιChainComplex (R := Coeff) (pointSimplex n)

def pointOut (n : ℕ) : (absC point).X n ⟶ Coeff :=
  Sigma.desc (fun _ : SingularSimplex point n => 𝟙 Coeff)

theorem pointIn_out (n : ℕ) : pointIn n ≫ pointOut n=𝟙 Coeff := by
  unfold pointIn pointOut
  exact Sigma.ι_comp_desc _ _

theorem pointOut_in (n : ℕ) : pointOut n ≫ pointIn n=𝟙 ((absC point).X n) := by
  apply SSet.chainComplex_hom_ext
  intro s
  rw [pointSimplex_unique n s]
  change pointIn n ≫ (pointOut n ≫ pointIn n)=pointIn n ≫ 𝟙 _
  rw [←Category.assoc,pointIn_out,Category.id_comp,Category.comp_id]

theorem pointOut_zero : pointOut 0=augmentation point := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  have hm : (singularSet point).ιChainComplex (R := Coeff) s ≫ pointOut 0=𝟙 Coeff := by
    unfold pointOut
    exact Sigma.ι_comp_desc _ _
  have h := congrArg (fun g : Coeff ⟶ Coeff => g (1 : ℤ)) hm
  exact h.trans (WST.Hodge.AugmentedSingularComplex.augmentation_generator point s).symm

def altCount (k : ℕ) : ℤ := ∑ i ∈ Finset.range k, (-1 : ℤ)^i

theorem altCount_succ (n : ℕ) : altCount (n+1)=altCount n+(-1 : ℤ)^n := by
  unfold altCount
  rw [Finset.sum_range_succ]

theorem altCount_pair (n : ℕ) : altCount (n+1)+altCount n=1 := by
  induction n with
  | zero => simp [altCount]
  | succ n ih =>
    calc
      altCount (n+1+1)+altCount (n+1) =
          altCount (n+1)+(-1 : ℤ)^(n+1)+altCount (n+1) := by rw [altCount_succ (n+1)]
      _ = altCount (n+1)+altCount n := by rw [altCount_succ n,pow_succ]; ring
      _ = 1 := ih

theorem altCount_binary (n : ℕ) : altCount n=0 ∨ altCount n=1 := by
  induction n with
  | zero => left; simp [altCount]
  | succ n ih =>
    have h := altCount_pair n
    rcases ih with h0|h1
    · right; omega
    · left; omega

theorem pointIn_boundary (n : ℕ) :
    pointIn (n+1) ≫ (absC point).d (n+1) n=altCount (n+2) • pointIn n := by
  change ((singularSet point).ιChainComplex (R := Coeff) (pointSimplex (n+1))) ≫
      ((singularSet point).chainComplex Coeff).d (n+1) n=_
  rw [SSet.ιChainComplex_d]
  have h : (∑ i : Fin (n+2), (-1 : ℤ)^i.val •
      ((singularSet point).ιChainComplex (R := Coeff)
        ((singularSet point).δ i (pointSimplex (n+1))))) =
      ∑ i : Fin (n+2), (-1 : ℤ)^i.val • pointIn n := by
    apply Finset.sum_congr rfl
    intro i hi
    have hi : (singularSet point).ιChainComplex (R := Coeff)
        ((singularSet point).δ i (pointSimplex (n+1))) = pointIn n :=
      congrArg (fun s : SingularSimplex point n => (singularSet point).ιChainComplex (R := Coeff) s)
        (pointSimplex_unique n ((singularSet point).δ i (pointSimplex (n+1))))
    exact congrArg (fun g : Coeff ⟶ (absC point).X n => (-1 : ℤ)^i.val • g) hi
  rw [h,←Finset.sum_smul]
  have hs : (∑ i : Fin (n+2), (-1 : ℤ)^i.val)=altCount (n+2) :=
    Fin.sum_univ_eq_sum_range (fun i : ℕ => (-1 : ℤ)^i) (n+2)
  rw [hs]

def pointAugIn (n : ℕ) : Coeff ⟶ (augmented point).X n :=
  match n with
  | 0 => 𝟙 Coeff
  | k+1 => pointIn k

def pointAugOut (n : ℕ) : (augmented point).X n ⟶ Coeff :=
  match n with
  | 0 => 𝟙 Coeff
  | k+1 => pointOut k

theorem pointAugIn_out (n : ℕ) : pointAugIn n ≫ pointAugOut n=𝟙 Coeff := by
  cases n with
  | zero => exact Category.id_comp _
  | succ n => exact pointIn_out n

theorem pointAugOut_in (n : ℕ) : pointAugOut n ≫ pointAugIn n=𝟙 ((augmented point).X n) := by
  cases n with
  | zero => exact Category.id_comp _
  | succ n => exact pointOut_in n

theorem pointAugIn_boundary (n : ℕ) :
    pointAugIn (n+1) ≫ (augmented point).d (n+1) n=altCount (n+1) • pointAugIn n := by
  cases n with
  | zero =>
    change pointIn 0 ≫ augmentation point = altCount 1 • 𝟙 Coeff
    rw [←pointOut_zero,pointIn_out]
    simp [altCount]
  | succ n => exact pointIn_boundary n

#print axioms pointSimplex_unique
#print axioms pointIn_out
#print axioms pointOut_in
#print axioms pointOut_zero
#print axioms altCount_succ
#print axioms altCount_pair
#print axioms altCount_binary
#print axioms pointIn_boundary
#print axioms pointAugIn_out
#print axioms pointAugOut_in
#print axioms pointAugIn_boundary
end
end WST.Hodge.AugmentedPointBasis
