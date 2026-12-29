import HodgeAdditiveConnecting
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Kernels
import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex

/-! Bridge the explicit additive connecting isomorphism to actual
ModuleCat chain complexes. The degree labels use k+3,k+2,k+1,k:
a degree-shifted augmentation can occupy index 0. Degreewise exactness
and the two middle exactness hypotheses are explicit. -/
namespace WST.Hodge.ModuleCatConnecting
open CategoryTheory Limits
open WST.Hodge.AdditiveConnecting
noncomputable section
universe u

abbrev ZMod := ModuleCat.{u} ℤ
abbrev ZChain := ChainComplex ZMod.{u} ℕ

def isoAddEquiv {X Y : ZMod.{u}} (e : X ≅ Y) : X ≃+ Y where
  toFun := e.hom
  invFun := e.inv
  left_inv x := congrArg (fun f : X ⟶ X => f x) e.hom_inv_id
  right_inv y := congrArg (fun f : Y ⟶ Y => f y) e.inv_hom_id
  map_add' := e.hom.hom.map_add

variable (Q : ShortComplex ZMod.{u})

theorem short_zero_apply (x : Q.X₁) : Q.g (Q.f x) = 0 :=
  congrArg (fun f : Q.X₁ ⟶ Q.X₃ => f x) Q.zero

local instance kernelModule : Module ℤ Q.g.hom.ker := Q.g.hom.ker.module

def toKernel : Q.X₁ →ₗ[ℤ] Q.g.hom.ker :=
  Q.f.hom.codRestrict _ (short_zero_apply Q)

local instance quotientModule : Module ℤ (Q.g.hom.ker ⧸ (toKernel Q).range) :=
  Submodule.Quotient.module (toKernel Q).range

set_option backward.defeqAttrib.useBackward true in
def explicitLeftData : Q.LeftHomologyData where
  K := ModuleCat.of ℤ Q.g.hom.ker
  H := ModuleCat.of ℤ (Q.g.hom.ker ⧸ (toKernel Q).range)
  i := ModuleCat.ofHom Q.g.hom.ker.subtype
  π := ModuleCat.ofHom (toKernel Q).range.mkQ
  wi := by
    ext z
    exact z.property
  hi := ModuleCat.kernelIsLimit Q.g
  wπ := by
    ext z
    change (toKernel Q).range.mkQ (toKernel Q z) = 0
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact ⟨z,rfl⟩
  hπ := ModuleCat.cokernelIsColimit (ModuleCat.ofHom (toKernel Q))

def explicitHomologyIso : Q.homology ≅ (explicitLeftData Q).H :=
  (explicitLeftData Q).homologyIso

def cycleAddEquiv : Q.g.hom.toAddMonoidHom.ker ≃+ Q.g.hom.ker where
  toFun z := ⟨z.val,z.property⟩
  invFun z := ⟨z.val,z.property⟩
  left_inv z := Subtype.ext rfl
  right_inv z := Subtype.ext rfl
  map_add' z w := Subtype.ext rfl

abbrev ShortAdditiveH := Homology Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom (short_zero_apply Q)

def classLinear : Q.g.hom.toAddMonoidHom.ker →+ (explicitLeftData Q).H :=
  ((toKernel Q).range.mkQ.toAddMonoidHom).comp (cycleAddEquiv Q).toAddMonoidHom

theorem classLinear_surj : Function.Surjective (classLinear Q) := by
  intro q
  let z : Q.g.hom.ker := Quotient.out q
  refine ⟨(cycleAddEquiv Q).symm z,?_⟩
  change (toKernel Q).range.mkQ ((cycleAddEquiv Q) ((cycleAddEquiv Q).symm z)) = q
  rw [AddEquiv.apply_symm_apply]
  exact Submodule.Quotient.mk_out q

theorem classLinear_kernel :
    (boundaryCycles Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom (short_zero_apply Q)).range =
      (classLinear Q).ker := by
  ext z
  change (∃ x, boundaryCycles Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom (short_zero_apply Q) x = z) ↔
    (toKernel Q).range.mkQ ((cycleAddEquiv Q) z) = 0
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
  constructor
  · rintro ⟨x,hx⟩
    exact ⟨x,Subtype.ext (congrArg (fun z : Q.g.hom.toAddMonoidHom.ker => z.val) hx)⟩
  · rintro ⟨x,hx⟩
    exact ⟨x,Subtype.ext (congrArg (fun z : Q.g.hom.ker => z.val) hx)⟩

def additiveToShortHomology : ShortAdditiveH Q ≃+ Q.homology :=
  (QuotientAddGroup.liftEquiv _ (classLinear_surj Q) (classLinear_kernel Q)).trans
    (isoAddEquiv (explicitHomologyIso Q).symm)

theorem additiveToShortHomology_class (z : Q.g.hom.toAddMonoidHom.ker) :
    additiveToShortHomology Q (classOf Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom
      (short_zero_apply Q) z) =
    (explicitHomologyIso Q).inv ((toKernel Q).range.mkQ ((cycleAddEquiv Q) z)) := rfl

theorem d_squared (C : ZChain.{u}) (i j k : ℕ) (x : C.X i) :
    C.d j k (C.d i j x) = 0 := by
  exact congrArg (fun f : C.X i ⟶ C.X k => f x) (C.d_comp_d i j k)

theorem map_d {C D : ZChain.{u}} (f : C ⟶ D) (i j : ℕ) (x : C.X i) :
    D.d i j (f.f i x) = f.f j (C.d i j x) :=
  congrArg (fun g : C.X i ⟶ D.X j => g x) (f.comm i j)

theorem middleExact_of_isZero (C : ZChain) (k : ℕ) (hz : IsZero (C.homology (k+1)))
    (x : C.X (k+1)) (hx : C.d (k+1) k x = 0) :
    ∃ y : C.X (k+2), C.d (k+2) (k+1) y = x := by
  let Q := C.sc' (k+2) (k+1) k
  let z : Q.g.hom.toAddMonoidHom.ker := ⟨x,hx⟩
  have hp : (ComplexShape.down ℕ).prev (k+1) = k+2 :=
    (ComplexShape.down ℕ).prev_eq' (by rfl)
  have hn : (ComplexShape.down ℕ).next (k+1) = k :=
    (ComplexShape.down ℕ).next_eq' (by rfl)
  let e := (additiveToShortHomology Q).trans
    (isoAddEquiv (C.homologyIsoSc' (k+2) (k+1) k hp hn).symm)
  have hzero : 𝟙 (C.homology (k+1)) = 0 := hz.eq_of_src _ _
  have hclass : e (classOf Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom (short_zero_apply Q) z) = 0 :=
    congrArg (fun f : C.homology (k+1) ⟶ C.homology (k+1) =>
      f (e (classOf Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom (short_zero_apply Q) z))) hzero
  have hcl : classOf Q.f.hom.toAddMonoidHom Q.g.hom.toAddMonoidHom (short_zero_apply Q) z = 0 :=
    e.injective (hclass.trans e.map_zero.symm)
  exact (class_zero_iff _ _ _ z).mp hcl

def gradedSegment {I M L : ZChain.{u}} (inc : I ⟶ M) (pr : M ⟶ L) (k : ℕ)
    (hi : ∀ n, Function.Injective (inc.f n))
    (hp : ∀ n, Function.Surjective (pr.f n))
    (he : ∀ n (x : M.X n), pr.f n x = 0 ↔ ∃ y : I.X n, inc.f n y = x)
    (hm1 : ∀ x : M.X (k+2), M.d (k+2) (k+1) x = 0 → ∃ y : M.X (k+3), M.d (k+3) (k+2) y = x)
    (hm0 : ∀ x : M.X (k+1), M.d (k+1) k x = 0 → ∃ y : M.X (k+2), M.d (k+2) (k+1) y = x) :
    Segment (I.X (k+2)) (I.X (k+1)) (I.X k) (M.X (k+3)) (M.X (k+2))
      (M.X (k+1)) (M.X k) (L.X (k+3)) (L.X (k+2)) (L.X (k+1)) where
  di1 := (I.d (k+2) (k+1)).hom.toAddMonoidHom
  di0 := (I.d (k+1) k).hom.toAddMonoidHom
  dm2 := (M.d (k+3) (k+2)).hom.toAddMonoidHom
  dm1 := (M.d (k+2) (k+1)).hom.toAddMonoidHom
  dm0 := (M.d (k+1) k).hom.toAddMonoidHom
  dl2 := (L.d (k+3) (k+2)).hom.toAddMonoidHom
  dl1 := (L.d (k+2) (k+1)).hom.toAddMonoidHom
  i1 := (inc.f (k+2)).hom.toAddMonoidHom
  i0 := (inc.f (k+1)).hom.toAddMonoidHom
  im := (inc.f k).hom.toAddMonoidHom
  p2 := (pr.f (k+3)).hom.toAddMonoidHom
  p1 := (pr.f (k+2)).hom.toAddMonoidHom
  p0 := (pr.f (k+1)).hom.toAddMonoidHom
  ddi := d_squared I (k+2) (k+1) k
  ddm2 := d_squared M (k+3) (k+2) (k+1)
  ddm1 := d_squared M (k+2) (k+1) k
  ddl := d_squared L (k+3) (k+2) (k+1)
  commI1 := map_d inc (k+2) (k+1)
  commI0 := map_d inc (k+1) k
  commP2 x := (map_d pr (k+3) (k+2) x).symm
  commP1 x := (map_d pr (k+2) (k+1) x).symm
  injI0 := hi (k+1)
  injIm := hi k
  exact1 := he (k+2)
  exact0 := he (k+1)
  surjP2 := hp (k+3)
  surjP1 := hp (k+2)
  middleExact1 := hm1
  middleExact0 := hm0

def gradedConnectingIso {I M L : ZChain.{u}} (inc : I ⟶ M) (pr : M ⟶ L) (k : ℕ)
    (hi : ∀ n, Function.Injective (inc.f n))
    (hp : ∀ n, Function.Surjective (pr.f n))
    (he : ∀ n (x : M.X n), pr.f n x = 0 ↔ ∃ y : I.X n, inc.f n y = x)
    (hm1 : IsZero (M.homology (k+2))) (hm0 : IsZero (M.homology (k+1))) :
    L.homology (k+2) ≃+ I.homology (k+1) := by
  let S := gradedSegment inc pr k hi hp he (middleExact_of_isZero M (k+1) hm1)
    (middleExact_of_isZero M k hm0)
  have hpL : (ComplexShape.down ℕ).prev (k+2) = k+3 :=
    (ComplexShape.down ℕ).prev_eq' (by rfl)
  have hnL : (ComplexShape.down ℕ).next (k+2) = k+1 :=
    (ComplexShape.down ℕ).next_eq' (by rfl)
  have hpI : (ComplexShape.down ℕ).prev (k+1) = k+2 :=
    (ComplexShape.down ℕ).prev_eq' (by rfl)
  have hnI : (ComplexShape.down ℕ).next (k+1) = k :=
    (ComplexShape.down ℕ).next_eq' (by rfl)
  exact (isoAddEquiv (L.homologyIsoSc' (k+3) (k+2) (k+1) hpL hnL)).trans
    ((additiveToShortHomology (L.sc' (k+3) (k+2) (k+1))).symm.trans
      ((connectingIso S).trans
        ((additiveToShortHomology (I.sc' (k+2) (k+1) k)).trans
          (isoAddEquiv (I.homologyIsoSc' (k+2) (k+1) k hpI hnI).symm))))

#print axioms isoAddEquiv
#print axioms explicitLeftData
#print axioms explicitHomologyIso
#print axioms classLinear_surj
#print axioms classLinear_kernel
#print axioms additiveToShortHomology
#print axioms additiveToShortHomology_class
#print axioms middleExact_of_isZero
#print axioms gradedSegment
#print axioms gradedConnectingIso
end
end WST.Hodge.ModuleCatConnecting
