import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.AlgebraicTopology.SimplexCategory.Basic

/-! Alexander–Whitney restrictions of genuine
singular simplices in the Mathlib singular simplicial set, and cap/cup
maps on its actual coproduct chain groups with integral coefficients.
Independent of the Pham simplex and integral cohomology drafts.

The finite face equations below isolate the overlap cancellation needed
for the cap-product differential formula in the dimensions used by
the plane, Cartier divisor and sextic comparisons. No theorem descending
these maps to homology/cohomology, relative groups, Thom or Chern class
is asserted here.

API checked against Mathlib commit 56a005855ea17e0b0958f73ec801ae140b0a1679:
SimplexCategory/Defs.lean, Basic.lean; SimplicialSet/Homology/Basic.lean
(ιChainComplex, ιChainComplex_d, chainComplexXCofan);
SingularSet.lean; SingularHomology/Basic.lean.
-/

namespace WST.Hodge.SingularAlexanderWhitney
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial

-- The interval inclusion sends the ordered i-th vertex to start+i.
def interval (m n start : ℕ) (h : start + m ≤ n) :
    SimplexCategory.mk m ⟶ SimplexCategory.mk n :=
  SimplexCategory.mkHom {
    toFun := fun i => ⟨start + i.val, by omega⟩
    monotone' := by
      intro i j hij
      exact Fin.le_iff_val_le_val.mpr
        (Nat.add_le_add_left (Fin.le_iff_val_le_val.mp hij) start) }

-- The common vertex p appears in BOTH restrictions; omitting it
-- would not give the Alexander–Whitney cap product.
def front (p q : ℕ) : SimplexCategory.mk p ⟶ SimplexCategory.mk (p+q) :=
  interval p (p+q) 0 (by omega)

def back (p q : ℕ) : SimplexCategory.mk q ⟶ SimplexCategory.mk (p+q) :=
  interval q (p+q) p (by omega)

theorem front_val (p q : ℕ) (i : Fin (p+1)) :
    ((front p q).toOrderHom i).val = i.val := by
  simp [front, interval, SimplexCategory.mkHom]

theorem back_val (p q : ℕ) (i : Fin (q+1)) :
    ((back p q).toOrderHom i).val = p+i.val := rfl

noncomputable abbrev singularSet (T : TopCat) := TopCat.toSSet.obj T

abbrev SingularSimplex (T : TopCat) (n : ℕ) :=
  (singularSet T).obj (Opposite.op (SimplexCategory.mk n))

noncomputable def restrict (T : TopCat) {m n : ℕ}
    (f : SimplexCategory.mk m ⟶ SimplexCategory.mk n)
    (s : SingularSimplex T n) : SingularSimplex T m :=
  (singularSet T).map f.op s

theorem restrict_comp (T : TopCat) {l m n : ℕ}
    (f : SimplexCategory.mk l ⟶ SimplexCategory.mk m)
    (g : SimplexCategory.mk m ⟶ SimplexCategory.mk n)
    (s : SingularSimplex T n) :
    restrict T f (restrict T g s) = restrict T (f ≫ g) s := by
  change ((singularSet T).map g.op ≫ (singularSet T).map f.op) s =
    (singularSet T).map (f ≫ g).op s
  rw [← (singularSet T).map_comp, ← op_comp]

-- This is the actual singular chain complex, not a second abstract
-- free group: SingularHomology.Basic defines the singular chain
-- functor via the chain complex of TopCat.toSSet.
abbrev Coeff := ModuleCat.of ℤ ℤ
noncomputable abbrev Chains (T : TopCat) (n : ℕ) :=
  ((singularSet T).chainComplex Coeff).X n

abbrev Cochain (T : TopCat) (n : ℕ) := Chains T n ⟶ Coeff

noncomputable def generator (T : TopCat) {n : ℕ}
    (s : SingularSimplex T n) : Chains T n :=
  ((singularSet T).ιChainComplex (R := Coeff) s) 1

-- On each summand of actual C_(p+q), evaluate the p-cochain on the
-- front face and multiply the back-face generator by that integer.
noncomputable def capSummand (T : TopCat) (p q : ℕ)
    (a : Cochain T p) (s : SingularSimplex T (p+q)) :
    Coeff ⟶ Chains T q :=
  (a (generator T (restrict T (front p q) s))) •
    (singularSet T).ιChainComplex (R := Coeff) (restrict T (back p q) s)

-- Actual linear extension on the Mathlib singular chain group.
noncomputable def cap (T : TopCat) (p q : ℕ) (a : Cochain T p) :
    Chains T (p+q) ⟶ Chains T q :=
  Sigma.desc (fun s => capSummand T p q a s)

theorem cap_on_summand (T : TopCat) (p q : ℕ) (a : Cochain T p)
    (s : SingularSimplex T (p+q)) :
    (singularSet T).ιChainComplex (R := Coeff) s ≫ cap T p q a =
      capSummand T p q a s := by
  unfold cap
  exact Sigma.ι_comp_desc _ _

-- The corresponding actual cup cochain; its descent to cohomology
-- must be proved as a separate Leibniz step.
noncomputable def cupSummand (T : TopCat) (p q : ℕ)
    (a : Cochain T p) (b : Cochain T q) (s : SingularSimplex T (p+q)) :
    Coeff ⟶ Coeff :=
  (a (generator T (restrict T (front p q) s)) *
    b (generator T (restrict T (back p q) s))) • (𝟙 Coeff)

noncomputable def cup (T : TopCat) (p q : ℕ)
    (a : Cochain T p) (b : Cochain T q) : Cochain T (p+q) :=
  Sigma.desc (fun s => cupSummand T p q a b s)

theorem cup_on_summand (T : TopCat) (p q : ℕ)
    (a : Cochain T p) (b : Cochain T q) (s : SingularSimplex T (p+q)) :
    (singularSet T).ιChainComplex (R := Coeff) s ≫ cup T p q a b =
      cupSummand T p q a b s := by
  unfold cup
  exact Sigma.ι_comp_desc _ _

-- Fixed-dimensional face equations as equalities of ACTUAL simplex
-- category morphisms. Restrict_comp lifts each to genuine singular
-- simplices. Early deletions 0..p change the front and shift the back.
-- Late deletions p+1..n retain the front and delete back vertex i-p.
-- The shared overlap is the last front-face deletion of δa and the
-- first back-face deletion of ∂(a cap s).

theorem aw_early_2_4 : ∀ i : Fin 3,
    (front 2 1 ≫ δ (⟨i.val, by omega⟩ : Fin 5) =
      δ (⟨i.val, by omega⟩ : Fin 4) ≫ front 3 1) ∧
    (back 2 1 ≫ δ (⟨i.val, by omega⟩ : Fin 5) =
      back 3 1) := by decide

theorem aw_late_2_4 : ∀ i : Fin 2,
    (front 2 1 ≫ δ (⟨i.val+3, by omega⟩ : Fin 5) =
      front 2 2) ∧
    (back 2 1 ≫ δ (⟨i.val+3, by omega⟩ : Fin 5) =
      δ (⟨i.val+1, by omega⟩ : Fin 3) ≫ back 2 2) := by decide

theorem aw_overlap_2_4 :
    (δ (3 : Fin 4) ≫ front 3 1 = front 2 2) ∧
    (δ (0 : Fin 3) ≫ back 2 2 = back 3 1) := by decide

theorem aw_early_2_6 : ∀ i : Fin 3,
    (front 2 3 ≫ δ (⟨i.val, by omega⟩ : Fin 7) =
      δ (⟨i.val, by omega⟩ : Fin 4) ≫ front 3 3) ∧
    (back 2 3 ≫ δ (⟨i.val, by omega⟩ : Fin 7) =
      back 3 3) := by decide

theorem aw_late_2_6 : ∀ i : Fin 4,
    (front 2 3 ≫ δ (⟨i.val+3, by omega⟩ : Fin 7) =
      front 2 4) ∧
    (back 2 3 ≫ δ (⟨i.val+3, by omega⟩ : Fin 7) =
      δ (⟨i.val+1, by omega⟩ : Fin 5) ≫ back 2 4) := by decide

theorem aw_overlap_2_6 :
    (δ (3 : Fin 4) ≫ front 3 3 = front 2 4) ∧
    (δ (0 : Fin 5) ≫ back 2 4 = back 3 3) := by decide

theorem aw_early_2_8 : ∀ i : Fin 3,
    (front 2 5 ≫ δ (⟨i.val, by omega⟩ : Fin 9) =
      δ (⟨i.val, by omega⟩ : Fin 4) ≫ front 3 5) ∧
    (back 2 5 ≫ δ (⟨i.val, by omega⟩ : Fin 9) =
      back 3 5) := by decide

theorem aw_late_2_8 : ∀ i : Fin 6,
    (front 2 5 ≫ δ (⟨i.val+3, by omega⟩ : Fin 9) =
      front 2 6) ∧
    (back 2 5 ≫ δ (⟨i.val+3, by omega⟩ : Fin 9) =
      δ (⟨i.val+1, by omega⟩ : Fin 7) ≫ back 2 6) := by decide

theorem aw_overlap_2_8 :
    (δ (3 : Fin 4) ≫ front 3 5 = front 2 6) ∧
    (δ (0 : Fin 7) ≫ back 2 6 = back 3 5) := by decide

theorem aw_early_4_8 : ∀ i : Fin 5,
    (front 4 3 ≫ δ (⟨i.val, by omega⟩ : Fin 9) =
      δ (⟨i.val, by omega⟩ : Fin 6) ≫ front 5 3) ∧
    (back 4 3 ≫ δ (⟨i.val, by omega⟩ : Fin 9) =
      back 5 3) := by decide

theorem aw_late_4_8 : ∀ i : Fin 4,
    (front 4 3 ≫ δ (⟨i.val+5, by omega⟩ : Fin 9) =
      front 4 4) ∧
    (back 4 3 ≫ δ (⟨i.val+5, by omega⟩ : Fin 9) =
      δ (⟨i.val+1, by omega⟩ : Fin 5) ≫ back 4 4) := by decide

theorem aw_overlap_4_8 :
    (δ (5 : Fin 6) ≫ front 5 3 = front 4 4) ∧
    (δ (0 : Fin 5) ≫ back 4 4 = back 5 3) := by decide

#print axioms front_val
#print axioms back_val
#print axioms restrict_comp
#print axioms cap_on_summand
#print axioms cup_on_summand
#print axioms aw_early_2_4
#print axioms aw_late_2_4
#print axioms aw_overlap_2_4
#print axioms aw_early_2_6
#print axioms aw_late_2_6
#print axioms aw_overlap_2_6
#print axioms aw_early_2_8
#print axioms aw_late_2_8
#print axioms aw_overlap_2_8
#print axioms aw_early_4_8
#print axioms aw_late_4_8
#print axioms aw_overlap_4_8
end WST.Hodge.SingularAlexanderWhitney
