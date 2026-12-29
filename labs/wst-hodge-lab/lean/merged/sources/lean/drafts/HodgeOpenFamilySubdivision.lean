import HodgeSingularSubdivisionLebesgue

/-! UNQUALIFIED DRAFT: arbitrary open-family actual relative small
denominator and eventual subdivision membership. A finite family is a
special case. The proof reduces finite chain support to the actual
coproduct universal property, avoiding a second basis construction.
No compile was attempted while the MCP transport is unavailable.
The draft also expresses actual degreewise quotient power nilpotence.
No quotient homotopy, acyclicity, excision, or orientation theorem is claimed. -/

namespace WST.Hodge.OpenFamilySubdivision
open CategoryTheory AlgebraicTopology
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

lemma family_eventually_add (n N k : ℕ) (x : (absC X).X n)
    (hx : ambPower X n N x ∈ familyDenominator X A U n) :
    ambPower X n (N+k) x ∈ familyDenominator X A U n := by
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    rw [Nat.add_succ,subdivisionPower_succ_f]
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
    rw [map_smul]
    exact Submodule.smul_mem _ a hN

/-- Every actual generator, evaluated at 1, eventually lies in the
family denominator, since every path term lifts to a cover member. -/
theorem generator_eventualFamily (n : ℕ) (s : SingularSimplex X n)
    (hop : ∀ i, IsOpen (U i)) (hc : Set.univ ⊆ ⋃ i, U i) :
    gen s 1 ∈ eventualFamily X A U n := by
  obtain ⟨N,hN⟩ := singular_paths_lift s U hop hc
  refine ⟨N,?_⟩
  let D := familyDenominator X A U n
  let Q := ModuleCat.of ℤ (((absC X).X n) ⧸ D)
  let q : (absC X).X n ⟶ Q := ModuleCat.ofHom D.mkQ
  have hq : gen s ≫ ambPower X n N ≫ q = 0 := by
    rw [← Category.assoc,singular_power_expansion,Preadditive.sum_comp]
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
    rw [← ht,← gen_induced (inclusion X (U i)) t,Category.assoc]
    change pathWeight n N p • (gen t ≫ inc X (U i) n ≫ q) = 0
    rw [hk,comp_zero,smul_zero]
  have h : D.mkQ (ambPower X n N (gen s 1)) = 0 :=
    congrArg (fun f : Coeff ⟶ Q => f 1) hq
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at h
  exact h

/-- Finite chain support through the actual coproduct universal property:
if its canonical quotient kills every generator, it is zero. -/
theorem all_chains_eventualFamily (n : ℕ) (x : (absC X).X n)
    (hop : ∀ i, IsOpen (U i)) (hc : Set.univ ⊆ ⋃ i, U i) :
    ∃ N : ℕ, ambPower X n N x ∈ familyDenominator X A U n := by
  let E := eventualFamily X A U n
  let Q := ModuleCat.of ℤ (((absC X).X n) ⧸ E)
  let q : (absC X).X n ⟶ Q := ModuleCat.ofHom E.mkQ
  have hq : q = 0 := by
    apply SSet.chainComplex_hom_ext
    intro s
    change gen s ≫ q = gen s ≫ 0
    rw [comp_zero]
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change E.mkQ (gen s 1) = 0
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact generator_eventualFamily X A U n s hop hc
  have hx : E.mkQ x = 0 :=
    congrArg (fun f : (absC X).X n ⟶ Q => f x) hq
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at hx
  exact hx

abbrev familyObj (n : ℕ) :=
  ModuleCat.of ℤ (((absC X).X n) ⧸ familyDenominator X A U n)

def familyQ (n : ℕ) : (absC X).X n ⟶ familyObj X A U n :=
  ModuleCat.ofHom (familyDenominator X A U n).mkQ

def familyS (n : ℕ) : familyObj X A U n ⟶ familyObj X A U n :=
  ModuleCat.ofHom ((familyDenominator X A U n).mapQ
    (familyDenominator X A U n) (famS X n).hom
      (family_subdivision_preserved X A U n))

def familyPower (n : ℕ) : ℕ → (familyObj X A U n ⟶ familyObj X A U n)
  | 0 => 𝟙 _
  | N+1 => familyPower n N ≫ familyS X A U n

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
  | zero => simp [familyPower,subdivisionPower_zero_f]
  | succ N ih =>
    rw [familyPower,← Category.assoc,ih,Category.assoc,familyS_spec,
      subdivisionPower_succ_f,Category.assoc]
    rfl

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
