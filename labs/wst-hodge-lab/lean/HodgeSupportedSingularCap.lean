import HodgeRelativeSingularCohomology
import HodgeSingularCapDifferential
/-! Actual supported cap at the relative-chain level. For an actual
topological pair (T,A), a relative integral cochain gives an ambient
cochain annihilating the inclusion image. Front-face restriction is
natural for the actual subspace inclusion, so cap with this cochain
kills the included chain image and descends to the relative chain
quotient with absolute target. The actual relative-source cap
differential is proved at (p,n)=(2,4). No excision, supported
(co)homology descent, Thom generator, Chern class or duality asserted. -/
namespace WST.Hodge.SupportedSingularCap
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial
open WST.Hodge.SingularAlexanderWhitney
open WST.Hodge.SingularCapDifferential (boundary cap_generator cap_differential_2_4)
open WST.Hodge.RelativeSingularCohomology
  (inclusion absC subC inc imageSub relChains relD relD_mkQ cochains delta relativeToAmbient relativeToAmbient_delta)
noncomputable section
set_option maxRecDepth 10000
set_option maxHeartbeats 6000000

variable (T : TopCat.{0}) (A : Set T)
local instance relativeModule (n : ℕ) : Module ℤ (relChains T A n) :=
  Submodule.Quotient.module (imageSub T A n)

def incSSet : singularSet (TopCat.of A) ⟶ singularSet T :=
  TopCat.toSSet.map (inclusion T A)

theorem inc_generator (n : ℕ) (s : SingularSimplex (TopCat.of A) n) :
    inc T A n (generator (TopCat.of A) s) =
      generator T ((incSSet T A).app _ s) := by
  have h := congrArg (fun f : Coeff ⟶ Chains T n => f (1 : ℤ))
    (SSet.ι_chainComplexMap_f (X := singularSet (TopCat.of A))
      (Y := singularSet T) (f := incSSet T A) (R := Coeff) s)
  exact h

theorem restrict_inc {m n : ℕ} (f : SimplexCategory.mk m ⟶ SimplexCategory.mk n)
    (s : SingularSimplex (TopCat.of A) n) :
    restrict T f ((incSSet T A).app _ s) =
      (incSSet T A).app _ (restrict (TopCat.of A) f s) := by
  have h := congrArg (fun g : (singularSet (TopCat.of A)).obj (Opposite.op (SimplexCategory.mk n)) ⟶
      (singularSet T).obj (Opposite.op (SimplexCategory.mk m)) => g s)
      ((incSSet T A).naturality f.op)
  exact h.symm

def ambientCochain (p : ℕ) (a : cochains T A p) : Cochain T p :=
  ModuleCat.ofHom (relativeToAmbient T A p a).val

theorem ambient_kills (p : ℕ) (a : cochains T A p) (y : (subC T A).X p) :
    ambientCochain T A p a (inc T A p y)=0 :=
  (relativeToAmbient T A p a).property y

theorem cap_kills_generator (p q : ℕ) (a : cochains T A p)
    (s : SingularSimplex (TopCat.of A) (p+q)) :
    cap T p q (ambientCochain T A p a) (inc T A (p+q) (generator (TopCat.of A) s))=0 := by
  rw [inc_generator,cap_generator,restrict_inc]
  rw [← inc_generator T A p (restrict (TopCat.of A) (front p q) s)]
  have hz : ambientCochain T A p a (inc T A p (generator (TopCat.of A) (restrict (TopCat.of A) (front p q) s)))=0 :=
    ambient_kills T A p a (generator (TopCat.of A) (restrict (TopCat.of A) (front p q) s))
  rw [hz]
  exact zero_zsmul _

theorem cap_kills_inclusion (p q : ℕ) (a : cochains T A p) :
    inc T A (p+q) ≫ cap T p q (ambientCochain T A p a)=0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T p q (ambientCochain T A p a) (inc T A (p+q) (generator (TopCat.of A) s))=0
  exact cap_kills_generator T A p q a s

def supportedCap (p q : ℕ) (a : cochains T A p) :
    relChains T A (p+q) →ₗ[ℤ] Chains T q :=
  (imageSub T A (p+q)).liftQ (cap T p q (ambientCochain T A p a)).hom (by
    rintro z ⟨y,rfl⟩
    apply LinearMap.mem_ker.mpr
    exact congrArg (fun f : (subC T A).X (p+q) ⟶ Chains T q => f y)
      (cap_kills_inclusion T A p q a))

theorem supportedCap_mkQ (p q : ℕ) (a : cochains T A p) (x : (absC T).X (p+q)) :
    supportedCap T A p q a ((imageSub T A (p+q)).mkQ x) =
      cap T p q (ambientCochain T A p a) x := rfl

theorem ambient_delta (p : ℕ) (a : cochains T A p) :
    ambientCochain T A (p+1) (delta T A p a) =
      boundary T p ≫ ambientCochain T A p a := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  exact relativeToAmbient_delta T A p a x

theorem supported_cap_differential_2_4 (a : cochains T A 2) (z : relChains T A 4) :
    supportedCap T A 2 1 a (relD T A 4 3 z) -
      supportedCap T A 3 1 (delta T A 2 a) z =
      boundary T 1 (supportedCap T A 2 2 a z) := by
  obtain ⟨x,rfl⟩ := (imageSub T A 4).mkQ_surjective z
  rw [relD_mkQ,supportedCap_mkQ,supportedCap_mkQ,supportedCap_mkQ,ambient_delta]
  exact congrArg (fun f : Chains T 4 ⟶ Chains T 1 => f x)
    (cap_differential_2_4 T (ambientCochain T A 2 a))

#print axioms inc_generator
#print axioms restrict_inc
#print axioms ambient_kills
#print axioms cap_kills_generator
#print axioms cap_kills_inclusion
#print axioms supportedCap
#print axioms supportedCap_mkQ
#print axioms ambient_delta
#print axioms supported_cap_differential_2_4
end
end WST.Hodge.SupportedSingularCap
