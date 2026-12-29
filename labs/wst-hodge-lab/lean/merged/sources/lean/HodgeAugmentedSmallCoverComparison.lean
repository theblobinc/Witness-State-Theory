import HodgeAugmentedSmallCover
import HodgeOpenCoverSmallRelative

/-! Actual two-open-cover small augmented inclusion is a chain homotopy
equivalence. Lift the already-qualified ordinary small quotient contraction
to the shifted augmented ambient complex; the bottom homotopy is zero,
the bottom small submodule is all ℤ, and R=1−dH−Hd retracts onto the
actual small chain sum. No assertion about rank or a generator. -/
noncomputable section
namespace WST.Hodge.AugmentedSmallCoverComparison
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.AugmentedSmallCover WST.Hodge.SmallQuotientFreeCore
open WST.Hodge.OpenCoverSmallRelative

variable (X : TopCat.{0}) (U V : Set X)
variable (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = Set.univ)
abbrev Q := quotientComplex X U U V

local instance quotientModule (n : ℕ) : Module ℤ (quotientChains X U U V n) :=
  Submodule.Quotient.module (denominator X U U V n)

def q (n : ℕ) : (D X).X (n+1) ⟶ (Q X U V).X n := quotientMap X U U V n

def s (n : ℕ) : (Q X U V).X n ⟶ (D X).X (n+1) := splitSection X U U V n

theorem sq (n : ℕ) : s X U V n ≫ q X U V n = 𝟙 _ :=
  splitSection_spec X U U V n

theorem q_comm (n : ℕ) :
    q X U V (n+1) ≫ (Q X U V).d (n+1) n =
      (D X).d (n+2) (n+1) ≫ q X U V n :=
  (quotientChainMap X U U V).comm (n+1) n

theorem denominator_eq_sum (n : ℕ) :
    denominator X U U V n = imageSub X U n ⊔ imageSub X V n := by
  change (imageSub X U n ⊔ imageSub X U n) ⊔ imageSub X V n = _
  rw [sup_idem]

theorem q_kills_small (n : ℕ) :
    (smallIncl X U V).f (n+1) ≫ q X U V n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  let z : (absC X).X n := x.val
  change (denominator X U U V n).mkQ z = 0
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ,denominator_eq_sum]
  exact x.property

def h : Homotopy (𝟙 (Q X U V)) 0 := openCoverContraction X U U V hU hV hc

def liftAt : (n : ℕ) → (D X).X n ⟶ (D X).X (n+1)
  | 0 => 0
  | n+1 => q X U V n ≫ (h X U V hU hV hc).hom n (n+1) ≫ s X U V (n+1)

theorem liftAt_beta (n : ℕ) :
    liftAt X U V hU hV hc (n+1) ≫ q X U V (n+1) =
      q X U V n ≫ (h X U V hU hV hc).hom n (n+1) := by
  change (q X U V n ≫ (h X U V hU hV hc).hom n (n+1) ≫ s X U V (n+1)) ≫ _ = _
  rw [Category.assoc,Category.assoc,sq,Category.comp_id]

theorem smallIncl_liftAt (n : ℕ) :
    (smallIncl X U V).f n ≫ liftAt X U V hU hV hc n = 0 := by
  cases n with
  | zero => change _ ≫ (0 : (D X).X 0 ⟶ (D X).X 1)=0; rw [comp_zero]
  | succ n =>
    change (smallIncl X U V).f (n+1) ≫
      (q X U V n ≫ (h X U V hU hV hc).hom n (n+1) ≫ s X U V (n+1))=0
    rw [← Category.assoc,q_kills_small,zero_comp]

def retractAt : (n : ℕ) → (D X).X n ⟶ (D X).X n
  | 0 => 𝟙 _ - liftAt X U V hU hV hc 0 ≫ (D X).d 1 0
  | n+1 => 𝟙 _ - ((D X).d (n+1) n ≫ liftAt X U V hU hV hc n +
      liftAt X U V hU hV hc (n+1) ≫ (D X).d (n+2) (n+1))

theorem retractAt_comm (n : ℕ) :
    retractAt X U V hU hV hc (n+1) ≫ (D X).d (n+1) n =
      (D X).d (n+1) n ≫ retractAt X U V hU hV hc n := by
  cases n with
  | zero =>
    simp only [retractAt,Preadditive.sub_comp,Preadditive.add_comp,
      Preadditive.comp_sub,Category.id_comp,Category.comp_id,
      Category.assoc,HomologicalComplex.d_comp_d,comp_zero,add_zero]
  | succ n =>
    simp only [retractAt,Preadditive.sub_comp,Preadditive.add_comp,
      Preadditive.comp_sub,Preadditive.comp_add,Category.id_comp,Category.comp_id,
      Category.assoc,HomologicalComplex.d_comp_d,comp_zero,add_zero]
    have hz : (D X).d (n+2) (n+1) ≫ ((D X).d (n+1) n ≫ liftAt X U V hU hV hc n) = 0 := by
      rw [← Category.assoc,HomologicalComplex.d_comp_d,zero_comp]
    rw [hz,zero_add]

def retractEnd : D X ⟶ D X :=
  ChainComplex.ofHom (retractAt X U V hU hV hc) (retractAt_comm X U V hU hV hc)

theorem retractAt_q (n : ℕ) :
    retractAt X U V hU hV hc (n+1) ≫ q X U V n = 0 := by
  cases n with
  | zero =>
    change retractAt X U V hU hV hc 1 ≫ q X U V 0 = 0
    have hz : retractAt X U V hU hV hc 1 =
        𝟙 ((D X).X 1) - liftAt X U V hU hV hc 1 ≫ (D X).d 2 1 := by
      change (𝟙 ((D X).X 1) - ((D X).d 1 0 ≫ (0 : (D X).X 0 ⟶ (D X).X 1) +
        liftAt X U V hU hV hc 1 ≫ (D X).d 2 1)) = _
      simp only [comp_zero,zero_add]
    rw [hz,Preadditive.sub_comp,Category.id_comp,Category.assoc]
    have hq := q_comm X U V 0
    rw [← hq,← Category.assoc,liftAt_beta,Category.assoc]
    rw [WST.Hodge.SmallRelativeDeformationRetract.quotient_h_bottom X U U V (h X U V hU hV hc),
      Category.comp_id,sub_self]
  | succ n =>
    change (𝟙 _ - ((D X).d (n+2) (n+1) ≫ liftAt X U V hU hV hc (n+1) +
      liftAt X U V hU hV hc (n+2) ≫ (D X).d (n+3) (n+2))) ≫ q X U V (n+1) = 0
    rw [Preadditive.sub_comp,Preadditive.add_comp,Category.id_comp]
    have h₁ :
        ((D X).d (n+2) (n+1) ≫ liftAt X U V hU hV hc (n+1)) ≫ q X U V (n+1) =
        q X U V (n+1) ≫ ((Q X U V).d (n+1) n ≫ (h X U V hU hV hc).hom n (n+1)) := by
      rw [Category.assoc,liftAt_beta,← Category.assoc,← q_comm,Category.assoc]
    have h₂ :
        (liftAt X U V hU hV hc (n+2) ≫ (D X).d (n+3) (n+2)) ≫ q X U V (n+1) =
        q X U V (n+1) ≫ ((h X U V hU hV hc).hom (n+1) (n+2) ≫ (Q X U V).d (n+2) (n+1)) := by
      rw [Category.assoc,← q_comm,← Category.assoc,liftAt_beta,Category.assoc]
    rw [h₁,h₂,← Preadditive.comp_add,
      WST.Hodge.SmallRelativeDeformationRetract.quotient_h_positive X U U V (h X U V hU hV hc),
      Category.comp_id,sub_self]

theorem retractAt_mem (n : ℕ) (x : (D X).X n) :
    retractAt X U V hU hV hc n x ∈ smallSub X U V n := by
  cases n with
  | zero => exact Submodule.mem_top
  | succ n =>
    let z : (absC X).X n := retractAt X U V hU hV hc (n+1) x
    have hh := congrArg (fun f : (D X).X (n+1) ⟶ (Q X U V).X n => f x)
      (retractAt_q X U V hU hV hc n)
    have hq : (denominator X U U V n).mkQ z = 0 := hh
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ,denominator_eq_sum] at hq
    exact hq

local instance smallModule (n : ℕ) : Module ℤ (smallSub X U V n) :=
  (smallSub X U V n).module

def rAt (n : ℕ) : (D X).X n ⟶ (smallComplex X U V).X n :=
  ModuleCat.ofHom ((retractAt X U V hU hV hc n).hom.codRestrict (smallSub X U V n)
    (retractAt_mem X U V hU hV hc n))

def retract : D X ⟶ smallComplex X U V where
  f := rAt X U V hU hV hc
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    exact congrArg (fun f : (D X).X i ⟶ (D X).X j => f x)
      ((retractEnd X U V hU hV hc).comm i j)

theorem retract_incl :
    retract X U V hU hV hc ≫ smallIncl X U V = retractEnd X U V hU hV hc := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

theorem incl_retractAt (n : ℕ) :
    (smallIncl X U V).f n ≫ retractAt X U V hU hV hc n = (smallIncl X U V).f n := by
  cases n with
  | zero =>
    rw [retractAt,Preadditive.comp_sub,Category.comp_id,← Category.assoc,
      smallIncl_liftAt,zero_comp,sub_zero]
  | succ n =>
    rw [retractAt,Preadditive.comp_sub,Category.comp_id,Preadditive.comp_add]
    have h₁ :
        (smallIncl X U V).f (n+1) ≫ ((D X).d (n+1) n ≫ liftAt X U V hU hV hc n) = 0 := by
      rw [← Category.assoc,(smallIncl X U V).comm (n+1) n,Category.assoc,smallIncl_liftAt,comp_zero]
    have h₂ :
        (smallIncl X U V).f (n+1) ≫ (liftAt X U V hU hV hc (n+1) ≫ (D X).d (n+2) (n+1)) = 0 := by
      rw [← Category.assoc,smallIncl_liftAt,zero_comp]
    rw [h₁,h₂,add_zero,sub_zero]

theorem incl_retract :
    smallIncl X U V ≫ retract X U V hU hV hc = 𝟙 _ := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply Subtype.ext
  exact congrArg (fun f : (smallComplex X U V).X n ⟶ (D X).X n => f x)
    (incl_retractAt X U V hU hV hc n)

def liftFamily (i j : ℕ) : (D X).X i ⟶ (D X).X j :=
  if h' : j=i+1 then by subst j; exact liftAt X U V hU hV hc i else 0

theorem liftFamily_adjacent (n : ℕ) :
    liftFamily X U V hU hV hc n (n+1) = liftAt X U V hU hV hc n := by
  simp [liftFamily]

def retractHomotopy : Homotopy (𝟙 (D X)) (retractEnd X U V hU hV hc) where
  hom := liftFamily X U V hU hV hc
  zero i j h' := by
    have hh : j ≠ i+1 := by intro hj; apply h'; simp [ComplexShape.down_Rel,hj]
    simp [liftFamily,hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,liftFamily_adjacent]
      change 𝟙 ((D X).X 0) = 0 + liftAt X U V hU hV hc 0 ≫ (D X).d 1 0 +
        retractAt X U V hU hV hc 0
      simp only [retractAt]
      abel
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex,
        liftFamily_adjacent,liftFamily_adjacent]
      change 𝟙 ((D X).X (n+1)) =
        (D X).d (n+1) n ≫ liftAt X U V hU hV hc n +
        liftAt X U V hU hV hc (n+1) ≫ (D X).d (n+2) (n+1) +
        retractAt X U V hU hV hc (n+1)
      simp only [retractAt]
      abel

def smallCoverEquiv : HomotopyEquiv (smallComplex X U V) (D X) where
  hom := smallIncl X U V
  inv := retract X U V hU hV hc
  homotopyHomInvId := by rw [incl_retract]
  homotopyInvHomId := by rw [retract_incl]; exact (retractHomotopy X U V hU hV hc).symm

def smallCoverHomologyIso (n : ℕ) :
    (smallComplex X U V).homology n ≅ (D X).homology n :=
  (smallCoverEquiv X U V hU hV hc).toHomologyIso n

#print axioms denominator_eq_sum
#print axioms q_kills_small
#print axioms liftAt_beta
#print axioms smallIncl_liftAt
#print axioms retractAt_comm
#print axioms retractAt_q
#print axioms retractAt_mem
#print axioms retract_incl
#print axioms incl_retract
#print axioms retractHomotopy
#print axioms smallCoverEquiv
#print axioms smallCoverHomologyIso
end WST.Hodge.AugmentedSmallCoverComparison
