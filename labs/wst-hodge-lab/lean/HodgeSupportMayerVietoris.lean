import HodgeOpenFamilyRelativeComparison
import HodgeSmallCoverIntersection

/-! Supported relative Mayer–Vietoris degreewise short exact row, with actual
singular chain image quotients. For open U,V, its right term compares to
C(X,U∪V), including its integral dual. No global orientation or Thom claim. -/
noncomputable section
namespace WST.Hodge.SupportMayerVietoris
open CategoryTheory
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.SmallCoverIntersection WST.Hodge.OpenFamilySubdivision
open WST.Hodge.OpenFamilyQuotient WST.Hodge.OpenFamilyRelativeComparison
open WST.Hodge.SmallRelativeIntegralCochains

variable (X : TopCat.{0}) (U V : Set X)

def two : Bool → Set X
  | false => U
  | true => V

theorem denominator_eq (n : ℕ) :
    familyDenominator X U (two X U V) n = imageSub X U n ⊔ imageSub X V n := by
  apply le_antisymm
  · apply sup_le le_sup_left
    apply iSup_le
    intro b
    cases b
    · exact le_sup_left
    · exact le_sup_right
  · apply sup_le le_sup_left
    exact image_le_family X U (two X U V) n true

abbrev C (A : Set X) := relativeComplex X A
abbrev R := familyComplex X U (two X U V)
abbrev L := C X (U ∩ V)
def P (n : ℕ) : ModuleCat.{0} ℤ :=
  ModuleCat.of ℤ ((C X U).X n × (C X V).X n)

def ofAdd {A B : ModuleCat.{0} ℤ} (f : A →+ B) : A ⟶ B :=
  @ModuleCat.ofHom ℤ _ A B A.isAddCommGroup A.isModule B.isAddCommGroup B.isModule {
    toFun := f
    map_add' := f.map_add
    map_smul' := by
      intro r x
      change f (A.isModule.smul r x) = B.isModule.smul r (f x)
      exact (congrArg f (int_smul_eq_zsmul A.isModule r x)).trans
        ((f.map_zsmul r x).trans (int_smul_eq_zsmul B.isModule r (f x)).symm) }

def dprod (i j : ℕ) : P X U V i ⟶ P X U V j :=
  ofAdd {
    toFun := fun x => ((C X U).d i j x.1,(C X V).d i j x.2)
    map_zero' := by
      apply Prod.ext
      · exact map_zero _
      · exact map_zero _
    map_add' := by
      intro x y
      apply Prod.ext
      · exact map_add _ _ _
      · exact map_add _ _ _ }

def middle : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X := P X U V
  d := dprod X U V
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext
    · change (C X U).d i j x.1 = 0
      rw [(C X U).shape i j h]; rfl
    · change (C X V).d i j x.2 = 0
      rw [(C X V).shape i j h]; rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext
    · exact congrArg (fun f : (C X U).X i ⟶ (C X U).X k => f x.1) ((C X U).d_comp_d i j k)
    · exact congrArg (fun f : (C X V).X i ⟶ (C X V).X k => f x.2) ((C X V).d_comp_d i j k)

abbrev toU := tripleRightChains X (U∩V) U Set.inter_subset_left
abbrev toV := tripleRightChains X (U∩V) V Set.inter_subset_right

def diag (n : ℕ) : (L X U V).X n ⟶ (middle X U V).X n :=
  ofAdd {
    toFun := fun x => ((toU X U V).f n x,(toV X U V).f n x)
    map_zero' := by
      apply Prod.ext
      · exact map_zero _
      · exact map_zero _
    map_add' := by
      intro x y
      apply Prod.ext
      · exact map_add _ _ _
      · exact map_add _ _ _ }

def left : L X U V ⟶ middle X U V where
  f := diag X U V
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Prod.ext
    · exact congrArg (fun f : (L X U V).X i ⟶ (C X U).X j => f x) ((toU X U V).comm i j)
    · exact congrArg (fun f : (L X U V).X i ⟶ (C X V).X j => f x) ((toV X U V).comm i j)

local instance qModule (n : ℕ) (D : Submodule ℤ ((absC X).X n)) :
    Module ℤ (((absC X).X n) ⧸ D) := Submodule.Quotient.module D

def qU (n : ℕ) : (C X U).X n ⟶ (R X U V).X n :=
  ModuleCat.ofHom ((imageSub X U n).mapQ (familyDenominator X U (two X U V) n)
    LinearMap.id (by rw [denominator_eq]; simpa using (le_sup_left : imageSub X U n ≤ imageSub X U n ⊔ imageSub X V n)))

def qV (n : ℕ) : (C X V).X n ⟶ (R X U V).X n :=
  ModuleCat.ofHom ((imageSub X V n).mapQ (familyDenominator X U (two X U V) n)
    LinearMap.id (by rw [denominator_eq]; simpa using (le_sup_right : imageSub X V n ≤ imageSub X U n ⊔ imageSub X V n)))

def diff (n : ℕ) : (middle X U V).X n ⟶ (R X U V).X n :=
  ofAdd {
    toFun := fun x => qU X U V n x.1 - qV X U V n x.2
    map_zero' := by change qU X U V n 0 - qV X U V n 0 = 0; rw [map_zero,map_zero,sub_self]
    map_add' := by
      intro x y
      change qU X U V n (x.1+y.1) - qV X U V n (x.2+y.2) =
        (qU X U V n x.1 - qV X U V n x.2) + (qU X U V n y.1 - qV X U V n y.2)
      rw [map_add,map_add]
      abel }

def right : middle X U V ⟶ R X U V where
  f := diff X U V
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨x,y⟩
    obtain ⟨a,rfl⟩ := (imageSub X U i).mkQ_surjective x
    obtain ⟨b,rfl⟩ := (imageSub X V i).mkQ_surjective y
    change familyD X U (two X U V) i j ((familyDenominator X U (two X U V) i).mkQ a -
      (familyDenominator X U (two X U V) i).mkQ b) =
      (familyDenominator X U (two X U V) j).mkQ ((absC X).d i j a) -
      (familyDenominator X U (two X U V) j).mkQ ((absC X).d i j b)
    rw [map_sub]
    rfl

theorem left_injective (n : ℕ) : Function.Injective ((left X U V).f n) := by
  intro x y h
  obtain ⟨a,rfl⟩ := (imageSub X (U∩V) n).mkQ_surjective x
  obtain ⟨b,rfl⟩ := (imageSub X (U∩V) n).mkQ_surjective y
  have hu : (imageSub X U n).mkQ a = (imageSub X U n).mkQ b := congrArg Prod.fst h
  have hv : (imageSub X V n).mkQ a = (imageSub X V n).mkQ b := congrArg Prod.snd h
  have hu' : a-b ∈ imageSub X U n := by
    have hz : (imageSub X U n).mkQ (a-b) = 0 := by rw [map_sub,hu,sub_self]
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at hz
    exact hz
  have hv' : a-b ∈ imageSub X V n := by
    have hz : (imageSub X V n).mkQ (a-b) = 0 := by rw [map_sub,hv,sub_self]
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at hz
    exact hz
  have hh : a-b ∈ imageSub X (U∩V) n := by
    rw [← image_inter]
    exact ⟨hu',hv'⟩
  have hz : (imageSub X (U∩V) n).mkQ (a-b) = 0 := by
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact hh
  rw [map_sub,sub_eq_zero] at hz
  exact hz

theorem right_surjective (n : ℕ) : Function.Surjective ((right X U V).f n) := by
  intro z
  obtain ⟨a,rfl⟩ := (familyDenominator X U (two X U V) n).mkQ_surjective z
  refine ⟨((imageSub X U n).mkQ a,0),?_⟩
  change qU X U V n ((imageSub X U n).mkQ a) - qV X U V n 0 = _
  rw [map_zero,sub_zero]
  rfl

theorem exact_at (n : ℕ) (x : (middle X U V).X n) :
    (right X U V).f n x = 0 ↔ ∃ y : (L X U V).X n, (left X U V).f n y = x := by
  rcases x with ⟨x,y⟩
  obtain ⟨a,rfl⟩ := (imageSub X U n).mkQ_surjective x
  obtain ⟨b,rfl⟩ := (imageSub X V n).mkQ_surjective y
  constructor
  · intro h
    change (familyDenominator X U (two X U V) n).mkQ a -
      (familyDenominator X U (two X U V) n).mkQ b = 0 at h
    rw [← map_sub,← LinearMap.mem_ker,Submodule.ker_mkQ,denominator_eq] at h
    obtain ⟨u,hu,v,hv,huv⟩ := Submodule.mem_sup.mp h
    refine ⟨(imageSub X (U∩V) n).mkQ (a-u),Prod.ext ?_ ?_⟩
    · change (imageSub X U n).mkQ (a-u) = (imageSub X U n).mkQ a
      have hz : (imageSub X U n).mkQ u = 0 := by
        rw [← LinearMap.mem_ker,Submodule.ker_mkQ]; exact hu
      rw [map_sub,hz,sub_zero]
    · change (imageSub X V n).mkQ (a-u) = (imageSub X V n).mkQ b
      have he : a-u = b+v := by
        calc
          a-u = (a-b)+b-u := by abel
          _ = b+v := by rw [← huv]; abel
      have hz : (imageSub X V n).mkQ v = 0 := by
        rw [← LinearMap.mem_ker,Submodule.ker_mkQ]; exact hv
      rw [he,map_add,hz,add_zero]
  · rintro ⟨z,hz⟩
    obtain ⟨c,rfl⟩ := (imageSub X (U∩V) n).mkQ_surjective z
    have h1 : (imageSub X U n).mkQ c = (imageSub X U n).mkQ a := congrArg Prod.fst hz
    have h2 : (imageSub X V n).mkQ c = (imageSub X V n).mkQ b := congrArg Prod.snd hz
    change qU X U V n ((imageSub X U n).mkQ a) -
      qV X U V n ((imageSub X V n).mkQ b) = 0
    rw [← h1,← h2]
    exact sub_self _

theorem cover_subset (b : Bool) : two X U V b ⊆ U∪V := by
  cases b
  · exact Set.subset_union_left
  · exact Set.subset_union_right

theorem cover_covers : U ∪ V ⊆ ⋃ b, two X U V b := by
  rintro x (hx|hx)
  · exact Set.mem_iUnion.mpr ⟨false,hx⟩
  · exact Set.mem_iUnion.mpr ⟨true,hx⟩

def comparison (hU : IsOpen U) (hV : IsOpen V) :
    HomotopyEquiv (R X U V) (C X (U∪V)) :=
  familyComparisonEquiv X (U∪V) U (two X U V) Set.subset_union_left
    (cover_subset X U V) (fun b => by cases b; exact hU; exact hV) (cover_covers X U V)

def homologyIso (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    (R X U V).homology n ≅ (C X (U∪V)).homology n :=
  (comparison X U V hU hV).toHomologyIso n

def cohomologyIso (hU : IsOpen U) (hV : IsOpen V) (n : ℕ) :
    (dualComplex (C X (U∪V))).homology n ≅ (dualComplex (R X U V)).homology n :=
  (dualHomotopyEquiv (comparison X U V hU hV)).toHomologyIso n

#print axioms denominator_eq
#print axioms middle
#print axioms left
#print axioms right
#print axioms left_injective
#print axioms right_surjective
#print axioms exact_at
#print axioms cover_subset
#print axioms cover_covers
#print axioms comparison
#print axioms homologyIso
#print axioms cohomologyIso
end WST.Hodge.SupportMayerVietoris
