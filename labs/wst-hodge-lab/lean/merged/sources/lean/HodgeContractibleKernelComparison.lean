import Mathlib.Algebra.Homology.Homotopy
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Abelian

/-! A split exact sequence of integral chain complexes with contractible
kernel yields a chain homotopy equivalence onto the quotient. The splitting
is only graded, not assumed compatible with the differentials. -/
noncomputable section
namespace WST.Hodge.ContractibleKernelComparison
open CategoryTheory Limits

variable (K B Q : ChainComplex (ModuleCat.{0} ℤ) ℕ)
  (i : K ⟶ B) (q : B ⟶ Q)
  (s : ∀ n, Q.X n ⟶ B.X n)
  (si : ∀ n, Function.Injective (i.f n))
  (ex : ∀ n, LinearMap.range (i.f n).hom = LinearMap.ker (q.f n).hom)
  (sq : ∀ n, s n ≫ q.f n = 𝟙 _)

include ex in
theorem iq_zero (n : ℕ) : i.f n ≫ q.f n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  have hh : i.f n x ∈ LinearMap.range (i.f n).hom := ⟨x,rfl⟩
  rw [ex n] at hh
  exact LinearMap.mem_ker.mp hh

include sq in
theorem s_beta (n : ℕ) (x : Q.X n) : q.f n (s n x) = x :=
  congrArg (fun f : Q.X n ⟶ Q.X n => f x) (sq n)

include ex sq in
theorem exists_projection (n : ℕ) (x : B.X n) :
    ∃ y : K.X n, i.f n y = x - s n (q.f n x) := by
  have h : x - s n (q.f n x) ∈ LinearMap.ker (q.f n).hom := by
    apply LinearMap.mem_ker.mpr
    change q.f n (x - s n (q.f n x)) = 0
    rw [map_sub, s_beta B Q q s sq, sub_self]
  rw [← ex n] at h
  exact h

def pValue (n : ℕ) (x : B.X n) : K.X n :=
  Classical.choose (exists_projection K B Q i q s ex sq n x)

theorem pValue_beta (n : ℕ) (x : B.X n) :
    i.f n (pValue K B Q i q s ex sq n x) = x - s n (q.f n x) :=
  Classical.choose_spec (exists_projection K B Q i q s ex sq n x)

include si in
def pAdd (n : ℕ) : B.X n →+ K.X n where
  toFun := pValue K B Q i q s ex sq n
  map_zero' := by
    apply si n
    simp only [pValue_beta,map_zero,sub_zero]
  map_add' := by
    intro x y
    apply si n
    simp only [pValue_beta,map_add]
    abel

def pAt (n : ℕ) : B.X n ⟶ K.X n :=
  @ModuleCat.ofHom ℤ _ (B.X n) (K.X n)
    (B.X n).isAddCommGroup (B.X n).isModule
    (K.X n).isAddCommGroup (K.X n).isModule {
    toFun := pAdd K B Q i q s si ex sq n
    map_add' := fun x y => (pAdd K B Q i q s si ex sq n).map_add x y
    map_smul' := by
      intro r x
      change (pAdd K B Q i q s si ex sq n) ((B.X n).isModule.smul r x) =
        (K.X n).isModule.smul r (pAdd K B Q i q s si ex sq n x)
      exact (congrArg (pAdd K B Q i q s si ex sq n)
        (int_smul_eq_zsmul (B.X n).isModule r x)).trans
        (((pAdd K B Q i q s si ex sq n).map_zsmul r x).trans
          (int_smul_eq_zsmul (K.X n).isModule r (pAdd K B Q i q s si ex sq n x)).symm) }

theorem p_beta (n : ℕ) (x : B.X n) :
    i.f n (pAt K B Q i q s si ex sq n x) = x - s n (q.f n x) :=
  pValue_beta K B Q i q s ex sq n x

theorem ip_beta (n : ℕ) :
    i.f n ≫ pAt K B Q i q s si ex sq n = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply si n
  change i.f n (pAt K B Q i q s si ex sq n (i.f n x)) = i.f n x
  rw [p_beta]
  have h : q.f n (i.f n x) = 0 :=
    congrArg (fun f : K.X n ⟶ Q.X n => f x) (iq_zero K B Q i q ex n)
  rw [h,map_zero,sub_zero]

variable (h : Homotopy (𝟙 K) 0)

def liftAt (n : ℕ) : B.X n ⟶ B.X (n+1) :=
  pAt K B Q i q s si ex sq n ≫ h.hom n (n+1) ≫ i.f (n+1)

theorem liftAt_q (n : ℕ) :
    liftAt K B Q i q s si ex sq h n ≫ q.f (n+1) = 0 := by
  rw [liftAt,Category.assoc,Category.assoc,iq_zero K B Q i q ex,comp_zero,comp_zero]

theorem i_liftAt (n : ℕ) :
    i.f n ≫ liftAt K B Q i q s si ex sq h n = h.hom n (n+1) ≫ i.f (n+1) := by
  rw [liftAt,← Category.assoc,ip_beta,Category.id_comp]

def retractAt : (n : ℕ) → B.X n ⟶ B.X n
  | 0 => 𝟙 _ - liftAt K B Q i q s si ex sq h 0 ≫ B.d 1 0
  | n+1 => 𝟙 _ - (B.d (n+1) n ≫ liftAt K B Q i q s si ex sq h n +
      liftAt K B Q i q s si ex sq h (n+1) ≫ B.d (n+2) (n+1))

theorem retractAt_comm (n : ℕ) :
    retractAt K B Q i q s si ex sq h (n+1) ≫ B.d (n+1) n =
      B.d (n+1) n ≫ retractAt K B Q i q s si ex sq h n := by
  cases n with
  | zero =>
    simp only [retractAt,Preadditive.sub_comp,Preadditive.add_comp,
      Preadditive.comp_sub,Category.id_comp,Category.comp_id,
      Category.assoc,HomologicalComplex.d_comp_d,comp_zero,add_zero]
  | succ n =>
    simp only [retractAt,Preadditive.sub_comp,Preadditive.add_comp,
      Preadditive.comp_sub,Preadditive.comp_add,Category.id_comp,Category.comp_id,
      Category.assoc,HomologicalComplex.d_comp_d,comp_zero,add_zero]
    have hz : B.d (n+2) (n+1) ≫ (B.d (n+1) n ≫ liftAt K B Q i q s si ex sq h n) = 0 := by
      rw [← Category.assoc,HomologicalComplex.d_comp_d,zero_comp]
    rw [hz,zero_add]

def retractEnd : B ⟶ B :=
  ChainComplex.ofHom (retractAt K B Q i q s si ex sq h) (retractAt_comm K B Q i q s si ex sq h)

theorem kernel_h_bottom : h.hom 0 1 ≫ K.d 1 0 = 𝟙 _ := by
  have hh := h.comm 0
  rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex] at hh
  simpa using hh.symm

theorem kernel_h_positive (n : ℕ) :
    K.d (n+1) n ≫ h.hom n (n+1) + h.hom (n+1) (n+2) ≫ K.d (n+2) (n+1) = 𝟙 _ := by
  have hh := h.comm (n+1)
  rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex] at hh
  simpa using hh.symm

theorem retractAt_q (n : ℕ) :
    retractAt K B Q i q s si ex sq h n ≫ q.f n = q.f n := by
  cases n with
  | zero =>
    rw [retractAt,Preadditive.sub_comp,Category.id_comp,Category.assoc,← q.comm,
      ← Category.assoc,liftAt_q,zero_comp,sub_zero]
  | succ n =>
    rw [retractAt,Preadditive.sub_comp,Preadditive.add_comp,Category.id_comp,
      Category.assoc,liftAt_q,comp_zero,Category.assoc,← q.comm,
      ← Category.assoc,liftAt_q,zero_comp,add_zero,sub_zero]

theorem i_retractAt (n : ℕ) :
    i.f n ≫ retractAt K B Q i q s si ex sq h n = 0 := by
  cases n with
  | zero =>
    rw [retractAt,Preadditive.comp_sub,Category.comp_id,← Category.assoc,i_liftAt,
      Category.assoc,i.comm,← Category.assoc,kernel_h_bottom,Category.id_comp,sub_self]
  | succ n =>
    rw [retractAt,Preadditive.comp_sub,Category.comp_id,Preadditive.comp_add]
    have h₁ : i.f (n+1) ≫ (B.d (n+1) n ≫ liftAt K B Q i q s si ex sq h n) =
        (K.d (n+1) n ≫ h.hom n (n+1)) ≫ i.f (n+1) := by
      rw [← Category.assoc,i.comm,Category.assoc,i_liftAt,← Category.assoc]
    have h₂ : i.f (n+1) ≫ (liftAt K B Q i q s si ex sq h (n+1) ≫ B.d (n+2) (n+1)) =
        (h.hom (n+1) (n+2) ≫ K.d (n+2) (n+1)) ≫ i.f (n+1) := by
      rw [← Category.assoc,i_liftAt,Category.assoc,i.comm,← Category.assoc]
    rw [h₁,h₂,← Preadditive.add_comp,kernel_h_positive,Category.id_comp,sub_self]

def rAt (n : ℕ) : Q.X n ⟶ B.X n :=
  s n ≫ retractAt K B Q i q s si ex sq h n

theorem r_q (n : ℕ) : rAt K B Q i q s si ex sq h n ≫ q.f n = 𝟙 _ := by
  rw [rAt,Category.assoc,retractAt_q,sq]

theorem q_r (n : ℕ) : q.f n ≫ rAt K B Q i q s si ex sq h n =
    retractAt K B Q i q s si ex sq h n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change retractAt K B Q i q s si ex sq h n (s n (q.f n x)) =
    retractAt K B Q i q s si ex sq h n x
  have hz : retractAt K B Q i q s si ex sq h n (i.f n (pAt K B Q i q s si ex sq n x)) = 0 :=
    congrArg (fun f : K.X n ⟶ B.X n => f (pAt K B Q i q s si ex sq n x))
      (i_retractAt K B Q i q s si ex sq h n)
  rw [p_beta,map_sub,sub_eq_zero] at hz
  exact hz.symm

theorem rAt_comm (n : ℕ) :
    rAt K B Q i q s si ex sq h (n+1) ≫ B.d (n+1) n =
      Q.d (n+1) n ≫ rAt K B Q i q s si ex sq h n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  have hh : q.f (n+1) (s (n+1) x) = x := s_beta B Q q s sq (n+1) x
  have he :
      q.f (n+1) ≫ (rAt K B Q i q s si ex sq h (n+1) ≫ B.d (n+1) n) =
        q.f (n+1) ≫ (Q.d (n+1) n ≫ rAt K B Q i q s si ex sq h n) := by
    rw [← Category.assoc,q_r,retractAt_comm,← Category.assoc,q.comm,Category.assoc,q_r]
  have he' := congrArg (fun f : B.X (n+1) ⟶ B.X n => f (s (n+1) x)) he
  change B.d (n+1) n (rAt K B Q i q s si ex sq h (n+1) (q.f (n+1) (s (n+1) x))) =
    rAt K B Q i q s si ex sq h n (Q.d (n+1) n (q.f (n+1) (s (n+1) x))) at he'
  change B.d (n+1) n (rAt K B Q i q s si ex sq h (n+1) x) =
    rAt K B Q i q s si ex sq h n (Q.d (n+1) n x)
  simpa only [hh] using he'

def invChains : Q ⟶ B :=
  ChainComplex.ofHom (rAt K B Q i q s si ex sq h) (rAt_comm K B Q i q s si ex sq h)

theorem inv_q : invChains K B Q i q s si ex sq h ≫ q = 𝟙 _ := by
  apply HomologicalComplex.hom_f_injective
  funext n
  exact r_q K B Q i q s si ex sq h n

theorem q_inv : q ≫ invChains K B Q i q s si ex sq h = retractEnd K B Q i q s si ex sq h := by
  apply HomologicalComplex.hom_f_injective
  funext n
  exact q_r K B Q i q s si ex sq h n

def liftFamily (a b : ℕ) : B.X a ⟶ B.X b :=
  if h' : b = a+1 then by subst b; exact liftAt K B Q i q s si ex sq h a else 0

theorem liftFamily_adjacent (n : ℕ) :
    liftFamily K B Q i q s si ex sq h n (n+1) = liftAt K B Q i q s si ex sq h n := by
  simp [liftFamily]

def retractHomotopy : Homotopy (𝟙 B) (retractEnd K B Q i q s si ex sq h) where
  hom := liftFamily K B Q i q s si ex sq h
  zero a b h' := by
    have hh : b ≠ a+1 := by intro hb; apply h'; simp [ComplexShape.down_Rel,hb]
    simp [liftFamily,hh]
  comm n := by
    cases n with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,liftFamily_adjacent]
      change 𝟙 (B.X 0) = 0 + liftAt K B Q i q s si ex sq h 0 ≫ B.d 1 0 +
        retractAt K B Q i q s si ex sq h 0
      simp only [retractAt]
      abel
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex,
        liftFamily_adjacent,liftFamily_adjacent]
      change 𝟙 (B.X (n+1)) =
        B.d (n+1) n ≫ liftAt K B Q i q s si ex sq h n +
        liftAt K B Q i q s si ex sq h (n+1) ≫ B.d (n+2) (n+1) +
        retractAt K B Q i q s si ex sq h (n+1)
      simp only [retractAt]
      abel

def comparisonEquiv : HomotopyEquiv B Q where
  hom := q
  inv := invChains K B Q i q s si ex sq h
  homotopyHomInvId := by rw [q_inv]; exact (retractHomotopy K B Q i q s si ex sq h).symm
  homotopyInvHomId := by rw [inv_q]

def comparisonHomologyIso (n : ℕ) : B.homology n ≅ Q.homology n :=
  (comparisonEquiv K B Q i q s si ex sq h).toHomologyIso n

#print axioms iq_zero
#print axioms exists_projection
#print axioms pAt
#print axioms p_beta
#print axioms ip_beta
#print axioms retractAt_comm
#print axioms retractAt_q
#print axioms i_retractAt
#print axioms r_q
#print axioms q_r
#print axioms rAt_comm
#print axioms inv_q
#print axioms q_inv
#print axioms retractHomotopy
#print axioms comparisonEquiv
#print axioms comparisonHomologyIso
end WST.Hodge.ContractibleKernelComparison
