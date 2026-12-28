import HodgeSmallCoverIntersection
import HodgeAugmentedSingularComplex

/-! Actual augmented small-cover exact sequence. The small complex is
the actual sum of the two singular chain images inside the ambient
augmented singular complex (bottom ℤ). No openness or cover hypothesis
is needed for degreewise exactness; homotopy comparison is separate. -/
noncomputable section
namespace WST.Hodge.AugmentedSmallCover
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.SmallCoverIntersection WST.Hodge.AugmentedSingularComplex

variable (X : TopCat.{0}) (U V : Set X)
abbrev I := augmented (TopCat.of ((U ∩ V) : Set X))
abbrev DU := augmented (TopCat.of U)
abbrev DV := augmented (TopCat.of V)
abbrev D := augmented X

def productObj (n : ℕ) : ModuleCat.{0} ℤ :=
  ModuleCat.of ℤ ((DU X U).X n × (DV X V).X n)

def ofAdd {A B : ModuleCat.{0} ℤ} (f : A →+ B) : A ⟶ B :=
  @ModuleCat.ofHom ℤ _ A B A.isAddCommGroup A.isModule B.isAddCommGroup B.isModule {
    toFun := f
    map_add' := f.map_add
    map_smul' := by
      intro r x
      change f (A.isModule.smul r x) = B.isModule.smul r (f x)
      exact (congrArg f (int_smul_eq_zsmul A.isModule r x)).trans
        ((f.map_zsmul r x).trans (int_smul_eq_zsmul B.isModule r (f x)).symm) }

def productMap {i j : ℕ} (f : (DU X U).X i ⟶ (DU X U).X j)
    (g : (DV X V).X i ⟶ (DV X V).X j) :
    productObj X U V i ⟶ productObj X U V j :=
  ofAdd {
    toFun := fun x => (f x.1,g x.2)
    map_zero' := by
      apply Prod.ext
      · change f 0=0
        exact f.hom.map_zero
      · change g 0=0
        exact g.hom.map_zero
    map_add' := by
      intro x y
      apply Prod.ext
      · change f (x.1+y.1)=f x.1+f y.1
        exact f.hom.map_add _ _
      · change g (x.2+y.2)=g x.2+g y.2
        exact g.hom.map_add _ _ }

def middle : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X := productObj X U V
  d i j := productMap X U V ((DU X U).d i j) ((DV X V).d i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext
    · change (DU X U).d i j x.1 = 0
      rw [(DU X U).shape i j h]; rfl
    · change (DV X V).d i j x.2 = 0
      rw [(DV X V).shape i j h]; rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext
    · exact congrArg (fun f : (DU X U).X i ⟶ (DU X U).X k => f x.1) ((DU X U).d_comp_d i j k)
    · exact congrArg (fun f : (DV X V).X i ⟶ (DV X V).X k => f x.2) ((DV X V).d_comp_d i j k)

def smallSub (n : ℕ) : Submodule ℤ ((D X).X n) :=
  match n with
  | 0 => ⊤
  | k+1 => imageSub X U k ⊔ imageSub X V k

local instance smallModule (n : ℕ) : Module ℤ (smallSub X U V n) :=
  (smallSub X U V n).module

theorem small_preserved (i j : ℕ) :
    smallSub X U V i ≤ (smallSub X U V j).comap ((D X).d i j).hom := by
  cases j with
  | zero => simp [smallSub]
  | succ j =>
    cases i with
    | zero =>
      intro x hx
      change (0 : (absC X).X j) ∈ imageSub X U j ⊔ imageSub X V j
      exact Submodule.zero_mem _
    | succ i =>
      change imageSub X U i ⊔ imageSub X V i ≤
        (imageSub X U j ⊔ imageSub X V j).comap ((absC X).d i j).hom
      exact sup_le ((image_preserved X U i j).trans (Submodule.comap_mono le_sup_left))
        ((image_preserved X V i j).trans (Submodule.comap_mono le_sup_right))

def smallD (i j : ℕ) : smallSub X U V i →ₗ[ℤ] smallSub X U V j :=
  (((D X).d i j).hom.comp (smallSub X U V i).subtype).codRestrict (smallSub X U V j)
    (fun x => small_preserved X U V i j x.property)

def smallComplex : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X n := ModuleCat.of ℤ (smallSub X U V n)
  d i j := ModuleCat.ofHom (smallD X U V i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    change (D X).d i j x.val = 0
    rw [(D X).shape i j h]; rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    exact congrArg (fun f : (D X).X i ⟶ (D X).X k => f x.val) ((D X).d_comp_d i j k)

def smallIncl : smallComplex X U V ⟶ D X where
  f n := ModuleCat.ofHom (smallSub X U V n).subtype
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

abbrev a := augMap (nestedInclusion X (U ∩ V) U Set.inter_subset_left)
abbrev b := augMap (nestedInclusion X (U ∩ V) V Set.inter_subset_right)
abbrev u := augMap (inclusion X U)
abbrev v := augMap (inclusion X V)

theorem a_u_eq_b_v (n : ℕ) :
    (a X U V).f n ≫ (u X U).f n = (b X U V).f n ≫ (v X V).f n := by
  cases n with
  | zero => rfl
  | succ n =>
    change (singularF.map (nestedInclusion X (U ∩ V) U Set.inter_subset_left)).f n ≫
      (singularF.map (inclusion X U)).f n =
      (singularF.map (nestedInclusion X (U ∩ V) V Set.inter_subset_right)).f n ≫
        (singularF.map (inclusion X V)).f n
    have hu := singularF.map_comp (nestedInclusion X (U ∩ V) U Set.inter_subset_left) (inclusion X U)
    have hv := singularF.map_comp (nestedInclusion X (U ∩ V) V Set.inter_subset_right) (inclusion X V)
    rw [nestedInclusion_comp] at hu hv
    exact congrArg (fun f : subC X (U ∩ V) ⟶ absC X => f.f n) (hu.symm.trans hv)

def leftAt (n : ℕ) : (I X U V).X n ⟶ (middle X U V).X n :=
  ofAdd {
    toFun := fun x => ((a X U V).f n x,-(b X U V).f n x)
    map_zero' := by
      apply Prod.ext
      · change (a X U V).f n 0 = 0
        exact map_zero _
      · change -((b X U V).f n 0) = 0
        rw [map_zero,neg_zero]
    map_add' := by
      intro x y
      apply Prod.ext
      · change (a X U V).f n (x+y)=(a X U V).f n x+(a X U V).f n y
        exact map_add _ _ _
      · change -((b X U V).f n (x+y))= -((b X U V).f n x)+ -((b X U V).f n y)
        rw [map_add,neg_add] }

def leftChains : I X U V ⟶ middle X U V where
  f := leftAt X U V
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext
    · exact congrArg (fun f : (I X U V).X i ⟶ (DU X U).X j => f x) ((a X U V).comm i j)
    · change (DV X V).d i j (- (b X U V).f i x) = -(b X U V).f j ((I X U V).d i j x)
      rw [map_neg]
      exact congrArg Neg.neg (congrArg (fun f : (I X U V).X i ⟶ (DV X V).X j => f x) ((b X U V).comm i j))

def ambientSum (n : ℕ) : (middle X U V).X n ⟶ (D X).X n :=
  ofAdd {
    toFun := fun x => (u X U).f n x.1+(v X V).f n x.2
    map_zero' := by
      change (u X U).f n 0+(v X V).f n 0=0
      rw [map_zero,map_zero,add_zero]
    map_add' := by
      intro x y
      change (u X U).f n (x.1+y.1)+(v X V).f n (x.2+y.2)=
        ((u X U).f n x.1+(v X V).f n x.2)+((u X U).f n y.1+(v X V).f n y.2)
      rw [map_add,map_add]
      abel }

theorem ambientSum_mem (n : ℕ) (x : (middle X U V).X n) :
    ambientSum X U V n x ∈ smallSub X U V n := by
  cases n with
  | zero => exact Submodule.mem_top
  | succ n =>
    change inc X U n x.1 + inc X V n x.2 ∈ imageSub X U n ⊔ imageSub X V n
    exact Submodule.add_mem _ ((show imageSub X U n ≤ imageSub X U n ⊔ imageSub X V n from le_sup_left) ⟨x.1,rfl⟩)
      ((show imageSub X V n ≤ imageSub X U n ⊔ imageSub X V n from le_sup_right) ⟨x.2,rfl⟩)

def rightAt (n : ℕ) : (middle X U V).X n ⟶ (smallComplex X U V).X n :=
  ModuleCat.ofHom ((ambientSum X U V n).hom.codRestrict (smallSub X U V n) (ambientSum_mem X U V n))

def rightChains : middle X U V ⟶ smallComplex X U V where
  f := rightAt X U V
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    change (D X).d i j ((u X U).f i x.1+(v X V).f i x.2) =
      (u X U).f j ((DU X U).d i j x.1)+(v X V).f j ((DV X V).d i j x.2)
    rw [map_add]
    exact congrArg₂ (· + ·)
      (congrArg (fun f : (DU X U).X i ⟶ (D X).X j => f x.1) ((u X U).comm i j))
      (congrArg (fun f : (DV X V).X i ⟶ (D X).X j => f x.2) ((v X V).comm i j))

theorem left_injective (n : ℕ) : Function.Injective ((leftChains X U V).f n) := by
  intro x y h
  have hh := congrArg Prod.fst h
  cases n with
  | zero => exact hh
  | succ n =>
    apply inclusion_degree_injective X (U ∩ V) n
    have hu := singularF.map_comp (nestedInclusion X (U∩V) U Set.inter_subset_left) (inclusion X U)
    rw [nestedInclusion_comp] at hu
    have hx := congrArg (fun f : subC X (U∩V) ⟶ absC X => f.f n x) hu
    have hy := congrArg (fun f : subC X (U∩V) ⟶ absC X => f.f n y) hu
    change inc X (U∩V) n x = inc X U n ((a X U V).f (n+1) x) at hx
    change inc X (U∩V) n y = inc X U n ((a X U V).f (n+1) y) at hy
    change (a X U V).f (n+1) x = (a X U V).f (n+1) y at hh
    exact hx.trans ((congrArg (inc X U n) hh).trans hy.symm)

theorem right_surjective (n : ℕ) : Function.Surjective ((rightChains X U V).f n) := by
  intro z
  cases n with
  | zero =>
    refine ⟨(z.val,0),?_⟩
    apply Subtype.ext
    change z.val+0=z.val
    exact add_zero _
  | succ n =>
    let zz : (absC X).X n := z.val
    have hz : zz ∈ imageSub X U n ⊔ imageSub X V n := z.property
    obtain ⟨x,hx,y,hy,hxy⟩ := Submodule.mem_sup.mp hz
    obtain ⟨a,ha⟩ := hx
    obtain ⟨b,hb⟩ := hy
    refine ⟨(a,b),?_⟩
    apply Subtype.ext
    change inc X U n a + inc X V n b = z.val
    exact (congrArg₂ (·+·) ha hb).trans hxy

theorem exact_at (n : ℕ) (x : (middle X U V).X n) :
    (rightChains X U V).f n x = 0 ↔ ∃ y : (I X U V).X n, (leftChains X U V).f n y = x := by
  constructor
  · intro hz
    have hs := congrArg Subtype.val hz
    cases n with
    | zero =>
      change ℤ × ℤ at x
      change x.1+x.2=0 at hs
      refine ⟨x.1,Prod.ext rfl ?_⟩
      change -x.1=x.2
      calc
        -x.1 = -x.1+(x.1+x.2) := by rw [hs,add_zero]
        _ = x.2 := by abel
    | succ n =>
      change ((subC X U).X n × (subC X V).X n) at x
      change inc X U n x.1+inc X V n x.2=0 at hs
      have hzU : inc X U n x.1 ∈ imageSub X U n := ⟨x.1,rfl⟩
      have hzV : inc X U n x.1 ∈ imageSub X V n := ⟨-x.2,by
        change inc X V n (-x.2) = inc X U n x.1
        rw [(inc X V n).hom.map_neg]
        calc
          -(inc X V n x.2) = (inc X U n x.1 + inc X V n x.2) - inc X V n x.2 := by rw [hs,zero_sub]
          _ = inc X U n x.1 := by abel⟩
      have hi : inc X U n x.1 ∈ imageSub X (U∩V) n := by
        rw [← image_inter X U V n]
        exact ⟨hzU,hzV⟩
      obtain ⟨y,hy⟩ := hi
      refine ⟨y,Prod.ext ?_ ?_⟩
      · apply inclusion_degree_injective X U n
        change inc X U n ((a X U V).f (n+1) y) = inc X U n x.1
        have hu := singularF.map_comp (nestedInclusion X (U∩V) U Set.inter_subset_left) (inclusion X U)
        rw [nestedInclusion_comp] at hu
        exact (congrArg (fun f : subC X (U∩V) ⟶ absC X => f.f n y) hu).symm.trans hy
      · apply inclusion_degree_injective X V n
        change inc X V n (-(b X U V).f (n+1) y) = inc X V n x.2
        rw [show inc X V n (-(b X U V).f (n+1) y) = -(inc X V n ((b X U V).f (n+1) y)) from (inc X V n).hom.map_neg _]
        have hv := singularF.map_comp (nestedInclusion X (U∩V) V Set.inter_subset_right) (inclusion X V)
        rw [nestedInclusion_comp] at hv
        have hh := (congrArg (fun f : subC X (U∩V) ⟶ absC X => f.f n y) hv).symm.trans hy
        change inc X V n ((b X U V).f (n+1) y) = inc X U n x.1 at hh
        rw [hh]
        calc
          -(inc X U n x.1) = -(inc X U n x.1)+(inc X U n x.1+inc X V n x.2) := by rw [hs,add_zero]
          _ = inc X V n x.2 := by abel
  · rintro ⟨y,rfl⟩
    apply Subtype.ext
    change (u X U).f n ((a X U V).f n y) + (v X V).f n (-(b X U V).f n y)=0
    rw [map_neg]
    have h := congrArg (fun f : (I X U V).X n ⟶ (D X).X n => f y) (a_u_eq_b_v X U V n)
    change (u X U).f n ((a X U V).f n y) = (v X V).f n ((b X U V).f n y) at h
    rw [h,add_neg_cancel]

#print axioms middle
#print axioms smallComplex
#print axioms smallIncl
#print axioms a_u_eq_b_v
#print axioms leftChains
#print axioms rightChains
#print axioms left_injective
#print axioms right_surjective
#print axioms exact_at
end WST.Hodge.AugmentedSmallCover
