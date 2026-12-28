import HodgeOpenCoverSmallRelative

/-! Dual integral cochain comparison of the actual small-relative complex
and relative singular chains. Explicit linear precomposition reverses maps,
takes a genuine chain homotopy to a genuine cochain homotopy, and induces
the actual degreewise cohomology isomorphism for the two-open-cover comparison.
No cap, Thom/Chern, Poincaré duality or geometric cycle claim. -/
noncomputable section
namespace WST.Hodge.SmallRelativeIntegralCochains
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.SmallRelativeDeformationRetract WST.Hodge.OpenCoverSmallRelative

abbrev dualObj (M : ModuleCat.{0} ℤ) : ModuleCat.{0} ℤ :=
  ModuleCat.of ℤ (M →ₗ[ℤ] ℤ)

/-- Actual integral dual map by precomposition. -/
def precomp {M N : ModuleCat.{0} ℤ} (f : M ⟶ N) : dualObj N ⟶ dualObj M :=
  ModuleCat.ofHom {
    toFun := fun φ => φ.comp f.hom
    map_add' := by
      intro φ ψ
      apply LinearMap.ext
      intro x
      rfl
    map_smul' := by
      intro a φ
      apply LinearMap.ext
      intro x
      rfl }

theorem precomp_id (M : ModuleCat.{0} ℤ) : precomp (𝟙 M) = 𝟙 (dualObj M) := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro φ
  apply LinearMap.ext
  intro x
  rfl

theorem precomp_zero (M N : ModuleCat.{0} ℤ) : precomp (0 : M ⟶ N) = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro φ
  apply LinearMap.ext
  intro x
  change φ 0 = 0
  exact map_zero φ

theorem precomp_comp {M N P : ModuleCat.{0} ℤ} (f : M ⟶ N) (g : N ⟶ P) :
    precomp (f ≫ g) = precomp g ≫ precomp f := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro φ
  apply LinearMap.ext
  intro x
  rfl

theorem precomp_add {M N : ModuleCat.{0} ℤ} (f g : M ⟶ N) :
    precomp (f+g) = precomp f + precomp g := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro φ
  apply LinearMap.ext
  intro x
  change φ (f x + g x) = φ (f x) + φ (g x)
  exact map_add φ _ _

/-- The actual integral cochain complex of any integral chain complex. -/
def dualComplex (C : ChainComplex (ModuleCat.{0} ℤ) ℕ) :
    CochainComplex (ModuleCat.{0} ℤ) ℕ where
  X n := dualObj (C.X n)
  d i j := precomp (C.d j i)
  shape i j h := by
    have hh : ¬ (ComplexShape.down ℕ).Rel j i := by
      simpa [ComplexShape.down_Rel,ComplexShape.up_Rel] using h
    change precomp (C.d j i) = 0
    rw [C.shape j i hh,precomp_zero]
  d_comp_d' i j k _ _ := by
    change precomp (C.d j i) ≫ precomp (C.d k j) = 0
    rw [← precomp_comp,C.d_comp_d,precomp_zero]

def dualMap {C D : ChainComplex (ModuleCat.{0} ℤ) ℕ} (f : C ⟶ D) :
    dualComplex D ⟶ dualComplex C where
  f n := precomp (f.f n)
  comm' i j _ := by
    change precomp (f.f i) ≫ precomp (C.d j i) =
      precomp (D.d j i) ≫ precomp (f.f j)
    rw [← precomp_comp,← precomp_comp,f.comm]

theorem dualMap_id (C : ChainComplex (ModuleCat.{0} ℤ) ℕ) :
    dualMap (𝟙 C) = 𝟙 (dualComplex C) := by
  apply HomologicalComplex.hom_f_injective
  funext n
  exact precomp_id _

theorem dualMap_comp {C D E : ChainComplex (ModuleCat.{0} ℤ) ℕ}
    (f : C ⟶ D) (g : D ⟶ E) :
    dualMap (f ≫ g) = dualMap g ≫ dualMap f := by
  apply HomologicalComplex.hom_f_injective
  funext n
  exact precomp_comp (f.f n) (g.f n)

def dualFamily {C D : ChainComplex (ModuleCat.{0} ℤ) ℕ} {f g : C ⟶ D}
    (h : Homotopy f g) (i j : ℕ) : (dualComplex D).X i ⟶ (dualComplex C).X j :=
  precomp (h.hom j i)

/-- Reverse the actual chain homotopy on dual cochains, including
the bottom and all positive degrees as true Mathlib Homotopy data. -/
def dualHomotopy {C D : ChainComplex (ModuleCat.{0} ℤ) ℕ} {f g : C ⟶ D}
    (h : Homotopy f g) : Homotopy (dualMap f) (dualMap g) where
  hom := dualFamily h
  zero i j h' := by
    have hh : ¬ (ComplexShape.down ℕ).Rel i j := by
      simpa [ComplexShape.down_Rel,ComplexShape.up_Rel] using h'
    change precomp (h.hom j i) = 0
    rw [h.zero j i hh,precomp_zero]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_cochainComplex,Homotopy.prevD_zero_cochainComplex]
      have hh := h.comm 0
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,zero_add] at hh
      change precomp (f.f 0) =
        precomp (D.d 1 0) ≫ precomp (h.hom 0 1) + 0 + precomp (g.f 0)
      rw [hh,precomp_add,precomp_comp,add_zero]
    | succ n =>
      rw [Homotopy.dNext_cochainComplex,Homotopy.prevD_succ_cochainComplex]
      have hh := h.comm (n+1)
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex] at hh
      change precomp (f.f (n+1)) =
        precomp (D.d (n+2) (n+1)) ≫ precomp (h.hom (n+1) (n+2)) +
        precomp (h.hom n (n+1)) ≫ precomp (C.d (n+1) n) + precomp (g.f (n+1))
      rw [hh,precomp_add,precomp_add,precomp_comp,precomp_comp]
      abel

def dualHomotopyEquiv {C D : ChainComplex (ModuleCat.{0} ℤ) ℕ}
    (e : HomotopyEquiv C D) : HomotopyEquiv (dualComplex D) (dualComplex C) where
  hom := dualMap e.hom
  inv := dualMap e.inv
  homotopyHomInvId := by
    rw [← dualMap_comp,← dualMap_id]
    exact dualHomotopy e.homotopyInvHomId
  homotopyInvHomId := by
    rw [← dualMap_comp,← dualMap_id]
    exact dualHomotopy e.homotopyHomInvId

variable (X : TopCat.{0}) (A U V : Set X)

/-- Explicit boundary binding to the earlier actual relative integral
cochain coboundary, rather than a separate invented cochain model. -/
theorem relativeDual_delta (n : ℕ) (φ : cochains X A n) (x : relChains X A (n+1)) :
    (show cochains X A (n+1) from (dualComplex (relativeComplex X A)).d n (n+1) φ) x =
      delta X A n φ x :=
  rfl

variable (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = Set.univ)

/-- Actual two-open-cover small-relative cochain homotopy equivalence. -/
def openCoverIntegralCochainEquiv :
    HomotopyEquiv (dualComplex (relativeComplex X A))
      (dualComplex (smallRelativeComplex X A U V)) :=
  dualHomotopyEquiv (openCoverHomotopyEquiv X A U V hU hV hc)

/-- Actual integral cohomology isomorphism in every degree, for the explicit
dual integral chain complexes (cochain homology). -/
def openCoverIntegralCohomologyIso (n : ℕ) :
    (dualComplex (relativeComplex X A)).homology n ≅
      (dualComplex (smallRelativeComplex X A U V)).homology n :=
  (openCoverIntegralCochainEquiv X A U V hU hV hc).toHomologyIso n

#print axioms precomp_id
#print axioms precomp_zero
#print axioms precomp_comp
#print axioms precomp_add
#print axioms dualComplex
#print axioms dualMap
#print axioms dualMap_id
#print axioms dualMap_comp
#print axioms dualHomotopy
#print axioms dualHomotopyEquiv
#print axioms relativeDual_delta
#print axioms openCoverIntegralCochainEquiv
#print axioms openCoverIntegralCohomologyIso
end WST.Hodge.SmallRelativeIntegralCochains
