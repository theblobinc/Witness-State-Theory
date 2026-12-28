import HodgeSingularSubdivisionLebesgue
import HodgeSmallQuotientSubdivision

/-! Actual pointwise nilpotence of the descended subdivision on the
integral small quotient, for any open cover U,V of T. Uses the exact
actual path expansion, subspace lifts and existing quotient basis;
finite support is expressed via the span of those basis vectors.
No contraction or cohomological excision theorem is asserted here. -/

namespace WST.Hodge.SmallQuotientNilpotence
open CategoryTheory AlgebraicTopology
open scoped BigOperators Simplicial
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.SingularSubdivisionMap WST.Hodge.SingularSubdivisionPowers
open WST.Hodge.SingularSubdivisionNaturality WST.Hodge.SingularSubdivisionLebesgue
open WST.Hodge.RelativeSingularCohomology WST.Hodge.SmallQuotientFreeCore
open WST.Hodge.SmallQuotientSubdivision
noncomputable section

variable (T : TopCat.{0}) (A U V : Set T)
local instance quotientModuleHere (n : ℕ) : Module ℤ (quotientChains T A U V n) :=
  Submodule.Quotient.module (denominator T A U V n)

/-- Actual repeated degreewise action of the descended chain map. -/
def quotientPower (n N : ℕ) : quotientObj T A U V n ⟶ quotientObj T A U V n :=
  Nat.rec (𝟙 (quotientObj T A U V n))
    (fun _ f => f ≫ quotientS T A U V n) N

lemma quotientPower_zero (n : ℕ) : quotientPower T A U V n 0 = 𝟙 _ := rfl
lemma quotientPower_succ (n N : ℕ) :
    quotientPower T A U V n (N+1) =
      quotientPower T A U V n N ≫ quotientS T A U V n := rfl

abbrev ambientPower (n N : ℕ) : (absC T).X n ⟶ (absC T).X n :=
  (subdivisionPower T N).f n

lemma ambientPower_zero (n : ℕ) : ambientPower T n 0 = 𝟙 _ := rfl
lemma ambientPower_succ (n N : ℕ) :
    ambientPower T n (N+1) = ambientPower T n N ≫ ambS T n := rfl

lemma ambientExpansion (n N : ℕ) (s : SingularSimplex T n) :
    generator T n s ≫ ambientPower T n N =
      ∑ p : PathIndex n N, pathWeight n N p •
        generator T n (realizeSingular
          (TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n)) s)
          (pathTuple n n N (canonicalVertices n) p)) :=
  singular_power_expansion s N

lemma quotientPower_spec (n N : ℕ) :
    quotientMap T A U V n ≫ quotientPower T A U V n N =
      ambientPower T n N ≫ quotientMap T A U V n := by
  induction N with
  | zero => rw [quotientPower_zero,ambientPower_zero,Category.comp_id,Category.id_comp]
  | succ N ih =>
    rw [quotientPower_succ,← Category.assoc,ih,Category.assoc,quotientS_spec,
      ambientPower_succ,Category.assoc]

/-- Every actual ambient generator becomes zero in the actual small
quotient after some finite iteration. -/
theorem generator_eventually_zero (n : ℕ) (s : SingularSimplex T n)
    (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = Set.univ) :
    ∃ N : ℕ, generator T n s ≫ quotientMap T A U V n ≫ quotientPower T A U V n N = 0 := by
  let C : Bool → Set T := fun i => if i then U else V
  have hop : ∀ i, IsOpen (C i) := by
    intro i
    cases i <;> simp [C,hU,hV]
  have hcov : Set.univ ⊆ ⋃ i, C i := by
    intro x hx
    have h : x ∈ U ∪ V := by rw [hc]; exact hx
    rcases h with hu | hv
    · exact Set.mem_iUnion.mpr ⟨true,by simpa [C] using hu⟩
    · exact Set.mem_iUnion.mpr ⟨false,by simpa [C] using hv⟩
  obtain ⟨N,hN⟩ := singular_paths_lift s C hop hcov
  refine ⟨N,?_⟩
  rw [quotientPower_spec,← Category.assoc,ambientExpansion,Preadditive.sum_comp]
  apply Finset.sum_eq_zero
  intro p hp
  rw [Preadditive.zsmul_comp]
  let r := realizeSingular
    (TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n)) s)
    (pathTuple n n N (canonicalVertices n) p)
  obtain ⟨i,t,ht⟩ := hN p
  have he : excluded T A U V n r := by
    cases i
    · right; right
      exact ⟨t,ht⟩
    · right; left
      exact ⟨t,ht⟩
  change pathWeight n N p • (generator T n r ≫ quotientMap T A U V n) = 0
  rw [quotient_kills_excluded_generator T A U V n r he,smul_zero]

/-- Once the degreewise power kills a vector, all further powers do. -/
lemma power_zero_add (n N k : ℕ) (x : quotientObj T A U V n)
    (h : quotientPower T A U V n N x = 0) :
    quotientPower T A U V n (N+k) x = 0 := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    rw [Nat.add_succ,quotientPower_succ]
    change quotientS T A U V n (quotientPower T A U V n (N+k) x) = 0
    rw [ih,map_zero]

/-- Locally nilpotent vectors form a submodule: the sum of two finite
killing exponents is a simultaneous killing exponent. -/
def nilpotentVectors (n : ℕ) : Submodule ℤ (quotientObj T A U V n) where
  carrier := {x | ∃ N : ℕ, quotientPower T A U V n N x = 0}
  zero_mem' := ⟨0,map_zero _⟩
  add_mem' := by
    intro x y hx hy
    obtain ⟨N,hN⟩ := hx
    obtain ⟨M,hM⟩ := hy
    refine ⟨N+M,?_⟩
    rw [map_add,power_zero_add T A U V n N M x hN,
      show quotientPower T A U V n (N+M) y = 0 by
        rw [Nat.add_comm]; exact power_zero_add T A U V n M N y hM,zero_add]
  smul_mem' := by
    intro a x hx
    obtain ⟨N,hN⟩ := hx
    refine ⟨N,?_⟩
    let f : quotientObj T A U V n →+ quotientObj T A U V n :=
      (quotientPower T A U V n N).hom.toAddMonoidHom
    change f x = 0 at hN
    change f ((quotientObj T A U V n).isModule.smul a x) = 0
    exact (congrArg f (int_smul_eq_zsmul (quotientObj T A U V n).isModule a x)).trans
      ((f.map_zsmul a x).trans (by rw [hN,zsmul_zero]))

/-- Every basis vector of the actual quotient is the quotient of an
actual generator and therefore locally nilpotent. -/
lemma quotientBasis_nilpotent (n : ℕ) (a : outsideIndex T A U V n)
    (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = Set.univ) :
    quotientBasis T A U V n a ∈ nilpotentVectors T A U V n := by
  obtain ⟨N,hN⟩ := generator_eventually_zero T A U V n a.val hU hV hc
  change ∃ N : ℕ, quotientPower T A U V n N (quotientBasis T A U V n a) = 0
  refine ⟨N,?_⟩
  rw [quotientBasis_generator]
  exact congrArg (fun f : Coeff ⟶ quotientObj T A U V n => f 1) hN

/-- Actual pointwise nilpotence on every integral quotient chain in
every degree. This uses the finite-span property of its concrete
basis, not uniform nilpotence in a fixed degree. -/
theorem quotient_pointwise_nilpotence (n : ℕ) (x : quotientObj T A U V n)
    (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = Set.univ) :
    ∃ N : ℕ, quotientPower T A U V n N x = 0 := by
  have hspan : Submodule.span ℤ (Set.range (quotientBasis T A U V n)) ≤
      nilpotentVectors T A U V n := by
    apply Submodule.span_le.mpr
    rintro y ⟨a,rfl⟩
    exact quotientBasis_nilpotent T A U V n a hU hV hc
  rw [(quotientBasis T A U V n).span_eq] at hspan
  exact hspan (Submodule.mem_top : x ∈ (⊤ : Submodule ℤ (quotientObj T A U V n)))

#print axioms quotientPower_spec
#print axioms generator_eventually_zero
#print axioms power_zero_add
#print axioms nilpotentVectors
#print axioms quotientBasis_nilpotent
#print axioms quotient_pointwise_nilpotence
end
end WST.Hodge.SmallQuotientNilpotence
