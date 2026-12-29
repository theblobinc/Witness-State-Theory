import HodgeSingularSubdivisionLebesgue

/-! Arbitrary open-family actual relative small
denominator and eventual subdivision membership. A finite family is a
special case. The proof reduces finite chain support to the actual
coproduct universal property, avoiding a second basis construction.
No quotient homotopy, acyclicity, excision, or orientation theorem is claimed. -/

namespace WST.Hodge.OpenFamilySubdivision
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.SingularSubdivisionMap WST.Hodge.SingularSubdivisionPowers
open WST.Hodge.SingularSubdivisionNaturality WST.Hodge.SingularSubdivisionLebesgue
open WST.Hodge.RelativeSingularCohomology
noncomputable section

variable {ι : Type*} (X : TopCat.{0}) (A : Set X) (U : ι → Set X)

def familyDenominator (n : ℕ) : Submodule ℤ ((absC X).X n) :=
  imageSub X A n ⊔ ⨆ i, imageSub X (U i) n

def famS (n : ℕ) : (absC X).X n ⟶ (absC X).X n := subdivisionAt X n
def famT (n : ℕ) : (absC X).X n ⟶ (absC X).X (n+1) :=
  WST.Hodge.SingularSubdivisionHomotopy.homotopyAt X n

lemma image_le_family (n : ℕ) (i : ι) :
    imageSub X (U i) n ≤ familyDenominator X A U n :=
  (le_iSup (fun i => imageSub X (U i) n) i).trans le_sup_right

theorem family_subdivision_preserved (n : ℕ) :
    familyDenominator X A U n ≤ (familyDenominator X A U n).comap (famS X n).hom := by
  apply sup_le
  · exact (image_subdivision_preserved X A n).trans
      (Submodule.comap_mono le_sup_left)
  · apply iSup_le
    intro i
    exact (image_subdivision_preserved X (U i) n).trans
      (Submodule.comap_mono (image_le_family X A U n i))

theorem family_homotopy_preserved (n : ℕ) :
    familyDenominator X A U n ≤ (familyDenominator X A U (n+1)).comap (famT X n).hom := by
  apply sup_le
  · exact (image_homotopy_preserved X A n).trans
      (Submodule.comap_mono le_sup_left)
  · apply iSup_le
    intro i
    exact (image_homotopy_preserved X (U i) n).trans
      (Submodule.comap_mono (image_le_family X A U (n+1) i))

theorem family_boundary_preserved (i j : ℕ) :
    familyDenominator X A U i ≤
      (familyDenominator X A U j).comap ((absC X).d i j).hom := by
  apply sup_le
  · intro x hx
    exact (show imageSub X A j ≤ familyDenominator X A U j from le_sup_left)
      (image_preserved X A i j hx)
  · apply iSup_le
    intro k x hx
    exact image_le_family X A U j k (image_preserved X (U k) i j hx)

abbrev ambPower (n N : ℕ) : (absC X).X n ⟶ (absC X).X n :=
  (subdivisionPower X N).f n

lemma ambPower_succ (n N : ℕ) :
    ambPower X n (N+1) = ambPower X n N ≫ famS X n := rfl

lemma ambPower_zero (n : ℕ) : ambPower X n 0 = 𝟙 _ := rfl

abbrev familyGen {Y : TopCat.{0}} {n : ℕ} (s : SingularSimplex Y n) :
    Coeff ⟶ (absC Y).X n  := gen s

lemma family_gen_inc (B : Set X) {n : ℕ} (t : SingularSimplex (TopCat.of B) n) :
    familyGen t ≫ inc X B n = familyGen (postSingular (inclusion X B) t) :=
  gen_induced (inclusion X B) t

lemma family_expansion (n N : ℕ) (s : SingularSimplex X n) :
    familyGen s ≫ ambPower X n N =
      ∑ p : PathIndex n N, pathWeight n N p •
        familyGen (realizeSingular
          (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s)
          (pathTuple n n N (canonicalVertices n) p)) :=
  singular_power_expansion s N

lemma family_eventually_add (n N k : ℕ) (x : (absC X).X n)
    (hx : ambPower X n N x ∈ familyDenominator X A U n) :
    ambPower X n (N+k) x ∈ familyDenominator X A U n := by
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    rw [Nat.add_succ,ambPower_succ]
    exact family_subdivision_preserved X A U n ih

def eventualFamily (n : ℕ) : Submodule ℤ ((absC X).X n) where
  carrier := {x | ∃ N : ℕ, ambPower X n N x ∈ familyDenominator X A U n}
  zero_mem' := ⟨0,by rw [map_zero]; exact Submodule.zero_mem _⟩
  add_mem' := by
    intro x y hx hy
    obtain ⟨N,hN⟩ := hx
    obtain ⟨M,hM⟩ := hy
    refine ⟨N+M,?_⟩
    rw [map_add]
    exact Submodule.add_mem _
      (family_eventually_add X A U n N M x hN)
      (by rw [Nat.add_comm]; exact family_eventually_add X A U n M N y hM)
  smul_mem' := by
    intro a x hx
    obtain ⟨N,hN⟩ := hx
    refine ⟨N,?_⟩
    let f : (absC X).X n →+ (absC X).X n :=
      (ambPower X n N).hom.toAddMonoidHom
    change f x ∈ familyDenominator X A U n at hN
    change f (((absC X).X n).isModule.smul a x) ∈ familyDenominator X A U n
    rw [congrArg f (int_smul_eq_zsmul ((absC X).X n).isModule a x), f.map_zsmul]
    rw [← int_smul_eq_zsmul ((absC X).X n).isModule a (f x)]
    exact Submodule.smul_mem _ a hN

-- The actual quotient's module structure is the quotient module, not
-- the definitionally different canonical integer action.
local instance familyQuotientModule (n : ℕ) (D : Submodule ℤ ((absC X).X n)) :
    Module ℤ (((absC X).X n) ⧸ D) := Submodule.Quotient.module D

abbrev genericQObj (n : ℕ) (D : Submodule ℤ ((absC X).X n)) :=
  ModuleCat.of ℤ (((absC X).X n) ⧸ D)

def genericQMap (n : ℕ) (D : Submodule ℤ ((absC X).X n)) :
    (absC X).X n ⟶ genericQObj X n D :=
  ModuleCat.ofHom D.mkQ

/-- Every actual generator, evaluated at 1, eventually lies in the
family denominator, since every path term lifts to a cover member. -/
theorem generator_eventualFamily (n : ℕ) (s : SingularSimplex X n)
    (hop : ∀ i, IsOpen (U i)) (hc : Set.univ ⊆ ⋃ i, U i) :
    familyGen s 1 ∈ eventualFamily X A U n := by
  obtain ⟨N,hN⟩ := singular_paths_lift s U hop hc
  refine ⟨N,?_⟩
  let D := familyDenominator X A U n
  let Q := genericQObj X n D
  let q : (absC X).X n ⟶ Q := genericQMap X n D
  have hq : familyGen s ≫ ambPower X n N ≫ q = 0 := by
    rw [← Category.assoc,family_expansion,Preadditive.sum_comp]
    apply Finset.sum_eq_zero
    intro p hp
    rw [Preadditive.zsmul_comp]
    obtain ⟨i,t,ht⟩ := hN p
    have hk : inc X (U i) n ≫ q = 0 := by
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro y
      change D.mkQ (inc X (U i) n y) = 0
      rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
      exact image_le_family X A U n i ⟨y,rfl⟩
    rw [← ht,← family_gen_inc X (U i) t,Category.assoc]
    change pathWeight n N p • (familyGen t ≫ inc X (U i) n ≫ q) = 0
    rw [hk,comp_zero,smul_zero]
  have h : D.mkQ (ambPower X n N (familyGen s 1)) = 0 :=
    congrArg (fun f : Coeff ⟶ Q => f 1) hq
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at h
  exact h

/-- Finite chain support through the actual coproduct universal property:
if its canonical quotient kills every generator, it is zero. -/
theorem all_chains_eventualFamily (n : ℕ) (x : (absC X).X n)
    (hop : ∀ i, IsOpen (U i)) (hc : Set.univ ⊆ ⋃ i, U i) :
    ∃ N : ℕ, ambPower X n N x ∈ familyDenominator X A U n := by
  let E := eventualFamily X A U n
  let Q := genericQObj X n E
  let q : (absC X).X n ⟶ Q := genericQMap X n E
  have hq : q = 0 := by
    apply SSet.chainComplex_hom_ext
    intro s
    change familyGen s ≫ q = familyGen s ≫ 0
    rw [comp_zero]
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change E.mkQ (familyGen s 1) = 0
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact generator_eventualFamily X A U n s hop hc
  have hx : E.mkQ x = 0 :=
    congrArg (fun f : (absC X).X n ⟶ Q => f x) hq
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at hx
  exact hx

abbrev familyObj (n : ℕ) :=
  genericQObj X n (familyDenominator X A U n)

def familyQ (n : ℕ) : (absC X).X n ⟶ familyObj X A U n :=
  genericQMap X n (familyDenominator X A U n)

def familyS (n : ℕ) : familyObj X A U n ⟶ familyObj X A U n :=
  ModuleCat.ofHom ((familyDenominator X A U n).mapQ
    (familyDenominator X A U n) (famS X n).hom
      (family_subdivision_preserved X A U n))

def familyPower (n N : ℕ) : familyObj X A U n ⟶ familyObj X A U n :=
  Nat.rec (𝟙 (familyObj X A U n)) (fun _ f => f ≫ familyS X A U n) N

lemma familyPower_zero (n : ℕ) : familyPower X A U n 0 = 𝟙 _ := rfl
lemma familyPower_succ (n N : ℕ) :
    familyPower X A U n (N+1) = familyPower X A U n N ≫ familyS X A U n := rfl

lemma familyS_spec (n : ℕ) :
    familyQ X A U n ≫ familyS X A U n = famS X n ≫ familyQ X A U n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

lemma familyPower_spec (n N : ℕ) :
    familyQ X A U n ≫ familyPower X A U n N =
      ambPower X n N ≫ familyQ X A U n := by
  induction N with
  | zero => rw [familyPower_zero,ambPower_zero,Category.comp_id,Category.id_comp]
  | succ N ih =>
    rw [familyPower_succ,← Category.assoc,ih,Category.assoc,familyS_spec,
      ambPower_succ,Category.assoc]

/-- Arbitrary open-family version. Every actual quotient chain has
a finite killing exponent. No uniform exponent over all chains. -/
theorem family_pointwise_nilpotence (n : ℕ) (z : familyObj X A U n)
    (hop : ∀ i, IsOpen (U i)) (hc : Set.univ ⊆ ⋃ i, U i) :
    ∃ N : ℕ, familyPower X A U n N z = 0 := by
  obtain ⟨x,rfl⟩ := (familyDenominator X A U n).mkQ_surjective z
  obtain ⟨N,hN⟩ := all_chains_eventualFamily X A U n x hop hc
  refine ⟨N,?_⟩
  have h := congrArg (fun f : (absC X).X n ⟶ familyObj X A U n => f x)
    (familyPower_spec X A U n N)
  have hz : (familyDenominator X A U n).mkQ (ambPower X n N x) = 0 := by
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact hN
  exact h.trans hz

#print axioms familyS_spec
#print axioms familyPower_spec
#print axioms family_pointwise_nilpotence
#print axioms family_subdivision_preserved
#print axioms family_homotopy_preserved
#print axioms family_boundary_preserved
#print axioms family_eventually_add
#print axioms eventualFamily
#print axioms generator_eventualFamily
#print axioms all_chains_eventualFamily

end
end WST.Hodge.OpenFamilySubdivision
