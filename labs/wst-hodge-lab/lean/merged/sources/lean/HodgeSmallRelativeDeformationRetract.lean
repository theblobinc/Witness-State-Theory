import HodgeSmallQuotientFreeCore
import HodgeActualSmallQuotientContraction

/-! Actual small-relative deformation retraction conditional on a genuine
Homotopy (𝟙 Q) 0 for Q=C(X)/(C(A)+C(U)+C(V)). The graded section is
the qualified complement-basis section, not assumed a chain map.
This draft does not establish geometric nilpotence, exactness or excision. -/
noncomputable section
namespace WST.Hodge.SmallRelativeDeformationRetract
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.SmallQuotientFreeCore

variable (X : TopCat.{0}) (A U V : Set X)

noncomputable abbrev B := relativeComplex X A
noncomputable abbrev Q := quotientComplex X A U V

local instance relModuleHere (n : ℕ) : Module ℤ (relChains X A n) :=
  Submodule.Quotient.module (imageSub X A n)

local instance quotientModuleHere (n : ℕ) : Module ℤ (quotientChains X A U V n) :=
  Submodule.Quotient.module (denominator X A U V n)

theorem nestedDenominator (n : ℕ) :
    imageSub X A n ≤ denominator X A U V n := le_sup_left.trans le_sup_left

/-- Actual map C(X)/C(A) to C(X)/(C(A)+C(U)+C(V)). -/
def qAt (n : ℕ) : (B X A).X n ⟶ (Q X A U V).X n :=
  ModuleCat.ofHom ((imageSub X A n).mapQ (denominator X A U V n) LinearMap.id
    (by simpa using nestedDenominator X A U V n))

theorem qAt_comm (n : ℕ) :
    qAt X A U V (n+1) ≫ (Q X A U V).d (n+1) n =
      (B X A).d (n+1) n ≫ qAt X A U V n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  obtain ⟨y,rfl⟩ := (imageSub X A (n+1)).mkQ_surjective x
  rfl

def q : B X A ⟶ Q X A U V :=
  ChainComplex.ofHom (qAt X A U V) (qAt_comm X A U V)

theorem qAt_surjective (n : ℕ) : Function.Surjective (qAt X A U V n) := by
  intro x
  obtain ⟨y,rfl⟩ := (denominator X A U V n).mkQ_surjective x
  exact ⟨(imageSub X A n).mkQ y,rfl⟩

theorem qAt_beta (n : ℕ) :
    (projectionChains X A).f n ≫ qAt X A U V n = quotientMap X A U V n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

/-- A degreewise section from the qualified complement basis. -/
def sAt (n : ℕ) : (Q X A U V).X n ⟶ (B X A).X n :=
  splitSection X A U V n ≫ (projectionChains X A).f n

theorem sAt_qAt (n : ℕ) : sAt X A U V n ≫ qAt X A U V n = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  have hh := congrArg (fun f : (absC X).X n ⟶ (Q X A U V).X n => f (splitSection X A U V n x))
    (qAt_beta X A U V n)
  exact hh.trans (congrArg (fun f : quotientObj X A U V n ⟶ quotientObj X A U V n => f x)
    (splitSection_spec X A U V n))

/-- The actual image of the small relative chains in C(X)/C(A):
the kernel of its canonical quotient to Q. -/
def K (n : ℕ) : Submodule ℤ ((B X A).X n) :=
  LinearMap.ker (qAt X A U V n).hom

local instance kModule (n : ℕ) : Module ℤ (K X A U V n) := (K X A U V n).module

theorem K_eq_denominator_image (n : ℕ) :
    K X A U V n = (denominator X A U V n).map (imageSub X A n).mkQ := by
  change LinearMap.ker ((imageSub X A n).mapQ (denominator X A U V n) LinearMap.id
    (by simpa using nestedDenominator X A U V n)) =
      (denominator X A U V n).map (imageSub X A n).mkQ
  rw [Submodule.ker_mapQ, Submodule.comap_id]

theorem K_preserved (i j : ℕ) :
    K X A U V i ≤ (K X A U V j).comap ((B X A).d i j).hom := by
  intro x hx
  have hz : qAt X A U V i x = 0 := LinearMap.mem_ker.mp hx
  have h := congrArg (fun f : (B X A).X i ⟶ (Q X A U V).X j => f x)
    ((q X A U V).comm i j)
  apply LinearMap.mem_ker.mpr
  change qAt X A U V j ((B X A).d i j x) = 0
  calc
    _ = (Q X A U V).d i j (qAt X A U V i x) := h.symm
    _ = 0 := by rw [hz,map_zero]

def kD (i j : ℕ) : K X A U V i →ₗ[ℤ] K X A U V j :=
  (((B X A).d i j).hom.comp (K X A U V i).subtype).codRestrict (K X A U V j)
    (fun x => K_preserved X A U V i j x.property)

def smallRelativeComplex : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X n := ModuleCat.of ℤ (K X A U V n)
  d i j := ModuleCat.ofHom (kD X A U V i j)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    change (B X A).d i j x.val = 0
    rw [(B X A).shape i j h]
    rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    exact congrArg (fun f : (B X A).X i ⟶ (B X A).X k => f x.val)
      ((B X A).d_comp_d i j k)

def iAt (n : ℕ) : (smallRelativeComplex X A U V).X n ⟶ (B X A).X n :=
  ModuleCat.ofHom (K X A U V n).subtype

def incl : smallRelativeComplex X A U V ⟶ B X A where
  f := iAt X A U V
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

theorem iAt_qAt (n : ℕ) : iAt X A U V n ≫ qAt X A U V n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  exact LinearMap.mem_ker.mp x.property

variable (h : Homotopy (𝟙 (Q X A U V)) 0)

/-- Lift the quotient contraction degreewise along (not necessarily a chain
map) section: H = s h q. -/
def liftAt (n : ℕ) : (B X A).X n ⟶ (B X A).X (n+1) :=
  qAt X A U V n ≫ h.hom n (n+1) ≫ sAt X A U V (n+1)

theorem liftAt_beta (n : ℕ) :
    liftAt X A U V h n ≫ qAt X A U V (n+1) =
      qAt X A U V n ≫ h.hom n (n+1) := by
  rw [liftAt,Category.assoc,Category.assoc,sAt_qAt,Category.comp_id]

theorem iAt_liftAt (n : ℕ) : iAt X A U V n ≫ liftAt X A U V h n = 0 := by
  rw [liftAt,← Category.assoc,iAt_qAt,zero_comp]

/-- R=id−dH−Hd, with the bottom-degree term treated explicitly. -/
def retractAt : (n : ℕ) → (B X A).X n ⟶ (B X A).X n
  | 0 => 𝟙 _ - liftAt X A U V h 0 ≫ (B X A).d 1 0
  | n+1 => 𝟙 _ - ((B X A).d (n+1) n ≫ liftAt X A U V h n +
      liftAt X A U V h (n+1) ≫ (B X A).d (n+2) (n+1))

/-- dR=Rd follows from d²=0, with no chain property of the section. -/
theorem retractAt_comm (n : ℕ) :
    retractAt X A U V h (n+1) ≫ (B X A).d (n+1) n =
      (B X A).d (n+1) n ≫ retractAt X A U V h n := by
  cases n with
  | zero =>
    simp only [retractAt,Preadditive.sub_comp,Preadditive.add_comp,
      Preadditive.comp_sub,Category.id_comp,Category.comp_id,
      Category.assoc,HomologicalComplex.d_comp_d,comp_zero,add_zero]
  | succ n =>
    simp only [retractAt,Preadditive.sub_comp,Preadditive.add_comp,
      Preadditive.comp_sub,Preadditive.comp_add,Category.id_comp,Category.comp_id,
      Category.assoc,HomologicalComplex.d_comp_d,comp_zero,add_zero]
    have hz : (B X A).d (n+2) (n+1) ≫ ((B X A).d (n+1) n ≫ liftAt X A U V h n) = 0 := by
      rw [← Category.assoc,HomologicalComplex.d_comp_d,zero_comp]
    rw [hz,zero_add]

def retractEnd : B X A ⟶ B X A :=
  ChainComplex.ofHom (retractAt X A U V h) (retractAt_comm X A U V h)

/-- Obtain the two quotient contraction equations directly from the actual
Mathlib homotopy, then use canonical q beta and naturality to prove qR=0. -/
theorem quotient_h_bottom :
    h.hom 0 1 ≫ (Q X A U V).d 1 0 = 𝟙 _ := by
  have hh := h.comm 0
  rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex] at hh
  simpa using hh.symm

theorem quotient_h_positive (n : ℕ) :
    (Q X A U V).d (n+1) n ≫ h.hom n (n+1) +
      h.hom (n+1) (n+2) ≫ (Q X A U V).d (n+2) (n+1) = 𝟙 _ := by
  have hh := h.comm (n+1)
  rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex] at hh
  simpa using hh.symm

theorem retractAt_qAt (n : ℕ) :
    retractAt X A U V h n ≫ qAt X A U V n = 0 := by
  cases n with
  | zero =>
    rw [retractAt,Preadditive.sub_comp,Category.id_comp,Category.assoc]
    have hq := qAt_comm X A U V 0
    rw [← hq,← Category.assoc,liftAt_beta,Category.assoc,quotient_h_bottom,Category.comp_id,sub_self]
  | succ n =>
    rw [retractAt,Preadditive.sub_comp,Preadditive.add_comp,Category.id_comp]
    have h₁ :
        ((B X A).d (n+1) n ≫ liftAt X A U V h n) ≫ qAt X A U V (n+1) =
        qAt X A U V (n+1) ≫ ((Q X A U V).d (n+1) n ≫ h.hom n (n+1)) := by
      rw [Category.assoc,liftAt_beta,← Category.assoc,← qAt_comm,Category.assoc]
    have h₂ :
        (liftAt X A U V h (n+1) ≫ (B X A).d (n+2) (n+1)) ≫ qAt X A U V (n+1) =
        qAt X A U V (n+1) ≫ (h.hom (n+1) (n+2) ≫ (Q X A U V).d (n+2) (n+1)) := by
      rw [Category.assoc,← qAt_comm,← Category.assoc,liftAt_beta,Category.assoc]
    rw [h₁,h₂,← Preadditive.comp_add,quotient_h_positive,Category.comp_id,sub_self]

/-- Restrict R to the actual kernel, yielding r:B→K. -/
def rAt (n : ℕ) : (B X A).X n ⟶ (smallRelativeComplex X A U V).X n :=
  ModuleCat.ofHom ((retractAt X A U V h n).hom.codRestrict (K X A U V n) (fun x => by
    apply LinearMap.mem_ker.mpr
    exact congrArg (fun f : (B X A).X n ⟶ (Q X A U V).X n => f x)
      (retractAt_qAt X A U V h n)))

def retract : B X A ⟶ smallRelativeComplex X A U V where
  f := rAt X A U V h
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    exact congrArg (fun f : (B X A).X i ⟶ (B X A).X j => f x)
      ((retractEnd X A U V h).comm i j)

theorem retract_incl :
    retract X A U V h ≫ incl X A U V = retractEnd X A U V h := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

/-- On the kernel H vanishes; its differential remains in the kernel, so
Ri=i exactly, not merely up to homotopy. -/
theorem iAt_retractAt (n : ℕ) :
    iAt X A U V n ≫ retractAt X A U V h n = iAt X A U V n := by
  cases n with
  | zero =>
    rw [retractAt,Preadditive.comp_sub,Category.comp_id,← Category.assoc,
      iAt_liftAt,zero_comp,sub_zero]
  | succ n =>
    rw [retractAt,Preadditive.comp_sub,Category.comp_id,Preadditive.comp_add]
    have h₁ :
        iAt X A U V (n+1) ≫ ((B X A).d (n+1) n ≫ liftAt X A U V h n) = 0 := by
      rw [← Category.assoc]
      change ((incl X A U V).f (n+1) ≫ (B X A).d (n+1) n) ≫ liftAt X A U V h n = 0
      rw [(incl X A U V).comm (n+1) n,Category.assoc]
      change (smallRelativeComplex X A U V).d (n+1) n ≫ (iAt X A U V n ≫ liftAt X A U V h n) = 0
      rw [iAt_liftAt,comp_zero]
    have h₂ :
        iAt X A U V (n+1) ≫ (liftAt X A U V h (n+1) ≫ (B X A).d (n+2) (n+1)) = 0 := by
      rw [← Category.assoc,iAt_liftAt,zero_comp]
    rw [h₁,h₂,add_zero,sub_zero]

theorem incl_retract :
    incl X A U V ≫ retract X A U V h = 𝟙 _ := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply Subtype.ext
  exact congrArg (fun f : (smallRelativeComplex X A U V).X n ⟶ (B X A).X n => f x)
    (iAt_retractAt X A U V h n)

def liftFamily (i j : ℕ) : (B X A).X i ⟶ (B X A).X j :=
  if h' : j = i+1 then by subst j; exact liftAt X A U V h i else 0

theorem liftFamily_adjacent (n : ℕ) :
    liftFamily X A U V h n (n+1) = liftAt X A U V h n := by
  simp [liftFamily]

/-- The original relative chain identity and R differ by dH+Hd. -/
def retractHomotopy : Homotopy (𝟙 (B X A)) (retractEnd X A U V h) where
  hom := liftFamily X A U V h
  zero i j h' := by
    have hh : j ≠ i+1 := by intro hj; apply h'; simp [ComplexShape.down_Rel,hj]
    simp [liftFamily,hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,liftFamily_adjacent]
      change 𝟙 ((B X A).X 0) = 0 + liftAt X A U V h 0 ≫ (B X A).d 1 0 +
        retractAt X A U V h 0
      simp only [retractAt]
      abel
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex,
        liftFamily_adjacent,liftFamily_adjacent]
      change 𝟙 ((B X A).X (n+1)) =
        (B X A).d (n+1) n ≫ liftAt X A U V h n +
        liftAt X A U V h (n+1) ≫ (B X A).d (n+2) (n+1) +
        retractAt X A U V h (n+1)
      simp only [retractAt]
      abel

/-- Actual chain deformation equivalence, under the supplied quotient
contraction. No long exact sequence or extra projectivity assumption. -/
def relativeHomotopyEquiv : HomotopyEquiv (smallRelativeComplex X A U V) (B X A) where
  hom := incl X A U V
  inv := retract X A U V h
  homotopyHomInvId := by rw [incl_retract]
  homotopyInvHomId := by rw [retract_incl]; exact (retractHomotopy X A U V h).symm

def relativeHomologyIso (n : ℕ) :
    (smallRelativeComplex X A U V).homology n ≅ (B X A).homology n :=
  (relativeHomotopyEquiv X A U V h).toHomologyIso n

#print axioms qAt_comm
#print axioms qAt_surjective
#print axioms qAt_beta
#print axioms sAt_qAt
#print axioms K_eq_denominator_image
#print axioms K_preserved
#print axioms smallRelativeComplex
#print axioms iAt_qAt
#print axioms liftAt_beta
#print axioms iAt_liftAt
#print axioms retractAt_comm
#print axioms retractAt_qAt
#print axioms retract_incl
#print axioms iAt_retractAt
#print axioms incl_retract
#print axioms retractHomotopy
#print axioms relativeHomotopyEquiv
#print axioms relativeHomologyIso
end WST.Hodge.SmallRelativeDeformationRetract
