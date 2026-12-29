import HodgeOpenCoverSmallRelative
import HodgeSmallCoverIntersection
import HodgeOpenFamilyKernel
import HodgeRelativePairMap

/-! Actual open-neighborhood relative excision. For X=U∪V, U,V open,
the canonical continuous-pair inclusion (U,U∩V)→(X,V) is a genuine
integral singular chain homotopy equivalence. First identify C(U)/(C(U∩V))
with the actual small-relative kernel via the exact singular image
intersection; then use qualified subdivision small-chain comparison.
No claim of geometric Thom/Hodge comparison. -/
noncomputable section
namespace WST.Hodge.OpenNeighborhoodExcision
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativePairMap WST.Hodge.SmallCoverIntersection
open WST.Hodge.SmallQuotientFreeCore WST.Hodge.SmallRelativeDeformationRetract
open WST.Hodge.OpenCoverSmallRelative WST.Hodge.OpenFamilyKernel

variable (X : TopCat.{0}) (U V : Set X)

abbrev P := relativeComplex (TopCat.of U) (pull X U V)
abbrev B := relativeComplex X V
abbrev S := smallRelativeComplex X V U V

def neighborhoodPair : PairMap (TopCat.of U) (pull X U V) X V :=
  ⟨inclusion X U,fun x hx => hx⟩

def j : P X U V ⟶ B X V := relativeChainMap (neighborhoodPair X U V)

theorem pull_inter_eq : pull X U (U ∩ V) = pull X U V := by
  ext x
  exact ⟨fun h => h.2,fun h => ⟨x.property,h⟩⟩

theorem inside_image_map (n : ℕ) :
    (imageSub (TopCat.of U) (pull X U V) n).map (inc X U n).hom =
      imageSub X (U∩V) n := by
  rw [← pull_inter_eq X U V]
  exact pull_image_map X U (U∩V) Set.inter_subset_left n

theorem denominator_sum (n : ℕ) :
    denominator X V U V n = imageSub X U n ⊔ imageSub X V n := by
  change (imageSub X V n ⊔ imageSub X U n) ⊔ imageSub X V n = _
  rw [sup_comm (imageSub X V n) (imageSub X U n),sup_assoc,sup_idem]

local instance relModuleHere (Y : TopCat.{0}) (A : Set Y) (n : ℕ) :
    Module ℤ (relChains Y A n) := Submodule.Quotient.module (imageSub Y A n)

local instance kModule (n : ℕ) : Module ℤ (K X V U V n) := (K X V U V n).module

theorem j_beta (n : ℕ) (x : (absC (TopCat.of U)).X n) :
    (j X U V).f n ((imageSub (TopCat.of U) (pull X U V) n).mkQ x) =
      (imageSub X V n).mkQ (inc X U n x) := rfl

theorem j_injective (n : ℕ) : Function.Injective ((j X U V).f n) := by
  apply LinearMap.ker_eq_bot.mp
  apply le_antisymm _ bot_le
  intro z hz
  obtain ⟨x,rfl⟩ := (imageSub (TopCat.of U) (pull X U V) n).mkQ_surjective z
  change (imageSub X V n).mkQ (inc X U n x) = 0 at hz
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at hz
  have hx : inc X U n x ∈ imageSub X U n ⊓ imageSub X V n := ⟨⟨x,rfl⟩,hz⟩
  rw [image_inter,← inside_image_map X U V n] at hx
  obtain ⟨y,hy,he⟩ := hx
  have hxy : y=x := inclusion_degree_injective X U n he
  subst y
  change (Submodule.Quotient.mk x : relChains (TopCat.of U) (pull X U V) n) = 0
  rw [Submodule.Quotient.mk_eq_zero]
  exact hy

theorem j_mem (n : ℕ) (z : (P X U V).X n) :
    (j X U V).f n z ∈ K X V U V n := by
  obtain ⟨x,rfl⟩ := (imageSub (TopCat.of U) (pull X U V) n).mkQ_surjective z
  rw [K_eq_denominator_image,denominator_sum,j_beta]
  exact ⟨inc X U n x,(show imageSub X U n ≤ imageSub X U n ⊔ imageSub X V n from le_sup_left) ⟨x,rfl⟩,rfl⟩

def toSmallAdd (n : ℕ) : (P X U V).X n →+ (S X U V).X n where
  toFun := fun x => ⟨(j X U V).f n x,j_mem X U V n x⟩
  map_zero' := by
    apply Subtype.ext
    change (j X U V).f n 0 = 0
    exact map_zero _
  map_add' := by
    intro x y
    apply Subtype.ext
    change (j X U V).f n (x+y)=(j X U V).f n x+(j X U V).f n y
    exact map_add _ _ _

def toSmallAt (n : ℕ) : (P X U V).X n ⟶ (S X U V).X n :=
  @ModuleCat.ofHom ℤ _ ((P X U V).X n) ((S X U V).X n)
    ((P X U V).X n).isAddCommGroup ((P X U V).X n).isModule
    ((S X U V).X n).isAddCommGroup ((S X U V).X n).isModule {
    toFun := toSmallAdd X U V n
    map_add' := (toSmallAdd X U V n).map_add
    map_smul' := by
      intro r x
      change (toSmallAdd X U V n) (((P X U V).X n).isModule.smul r x) =
        ((S X U V).X n).isModule.smul r (toSmallAdd X U V n x)
      exact (congrArg (toSmallAdd X U V n) (int_smul_eq_zsmul ((P X U V).X n).isModule r x)).trans
        (((toSmallAdd X U V n).map_zsmul r x).trans
          (int_smul_eq_zsmul ((S X U V).X n).isModule r (toSmallAdd X U V n x)).symm) }

def toSmall : P X U V ⟶ S X U V where
  f := toSmallAt X U V
  comm' i k _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    apply Subtype.ext
    exact congrArg (fun f : (P X U V).X i ⟶ (B X V).X k => f z) ((j X U V).comm i k)

theorem toSmall_incl : toSmall X U V ≫ incl X V U V = j X U V := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

theorem toSmall_injective (n : ℕ) : Function.Injective (toSmallAt X U V n) := by
  intro x y h
  apply j_injective X U V n
  exact congrArg Subtype.val h

theorem toSmall_surjective (n : ℕ) : Function.Surjective (toSmallAt X U V n) := by
  intro z
  let zz : (B X V).X n := z.val
  have hz : zz ∈ K X V U V n := z.property
  rw [K_eq_denominator_image,denominator_sum] at hz
  obtain ⟨a,ha,haz⟩ := hz
  obtain ⟨u,hu,v,hv,huv⟩ := Submodule.mem_sup.mp ha
  obtain ⟨x,hx⟩ := hu
  have hv0 : (imageSub X V n).mkQ v=0 := by
    change (Submodule.Quotient.mk v : relChains X V n) = 0
    rw [Submodule.Quotient.mk_eq_zero]
    exact hv
  refine ⟨(imageSub (TopCat.of U) (pull X U V) n).mkQ x,?_⟩
  apply Subtype.ext
  change (j X U V).f n ((imageSub (TopCat.of U) (pull X U V) n).mkQ x) = z.val
  rw [j_beta,hx]
  have hh : (imageSub X V n).mkQ (u+v) = z.val := by rw [huv]; exact haz
  rw [map_add,hv0,add_zero] at hh
  exact hh

def toSmallIso : P X U V ≅ S X U V := by
  letI : ∀ n, IsIso ((toSmall X U V).f n) := fun n =>
    (ConcreteCategory.isIso_iff_bijective _).mpr ⟨toSmall_injective X U V n,toSmall_surjective X U V n⟩
  letI : IsIso (toSmall X U V) := HomologicalComplex.Hom.isIso_of_components _
  exact asIso (toSmall X U V)

variable (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = Set.univ)

def neighborhoodEquiv : HomotopyEquiv (P X U V) (B X V) :=
  (HomotopyEquiv.ofIso (toSmallIso X U V)).trans
    (openCoverHomotopyEquiv X V U V hU hV hc)

theorem neighborhoodEquiv_hom :
    (neighborhoodEquiv X U V hU hV hc).hom = j X U V := toSmall_incl X U V

def neighborhoodHomologyIso (n : ℕ) :
    (P X U V).homology n ≅ (B X V).homology n :=
  (neighborhoodEquiv X U V hU hV hc).toHomologyIso n

/-- The actual point-neighborhood cover for a closed singleton. -/
theorem neighborhood_point_cover (x : X) (hx : x ∈ U) :
    U ∪ ({x} : Set X)ᶜ = Set.univ := by
  ext y
  constructor
  · intro _; trivial
  · intro _
    by_cases hxy : y=x
    · exact Or.inl (hxy.symm ▸ hx)
    · exact Or.inr hxy

def pointNeighborhoodHomologyIso (x : X) (hx : x∈U)
    (hop : IsOpen U) (hclosed : IsClosed ({x} : Set X)) (n : ℕ) :
    (relativeComplex (TopCat.of U) (pull X U ({x} : Set X)ᶜ)).homology n ≅
      (relativeComplex X ({x} : Set X)ᶜ).homology n :=
  neighborhoodHomologyIso X U ({x} : Set X)ᶜ hop hclosed.isOpen_compl
    (neighborhood_point_cover X U x hx) n

#print axioms pull_inter_eq
#print axioms inside_image_map
#print axioms j_injective
#print axioms j_mem
#print axioms toSmall_incl
#print axioms toSmall_injective
#print axioms toSmall_surjective
#print axioms toSmallIso
#print axioms neighborhoodEquiv
#print axioms neighborhoodEquiv_hom
#print axioms neighborhoodHomologyIso
#print axioms neighborhood_point_cover
#print axioms pointNeighborhoodHomologyIso
end WST.Hodge.OpenNeighborhoodExcision
