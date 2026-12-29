import OMAReductions.R_wp_hodge_conjecture_R3_H2_R2_H2_R2
import OMAPrimitiveRelativeCharge

/-!
Exact target of OMA primitive detection, with all of its actual cap, cut,
smoothness, off-diagonal and nonzero ambient cocycle premises retained.
No theorem of geometric support existence is asserted.
-/
open OMA.S_wp_hodge_conjecture
open scoped Classical BigOperators
noncomputable section
namespace WST.OMAPrimitiveH1Interface
open WST.OMAPrimitiveRelativeCharge

/-- A producer vanishes only the primitive charge modulo supported cycles,
supported boundaries and actual higher Hodge caps. -/
def PrimitiveChargeProducer : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  let E := HSpace n
  let Z := fun α : Chain 2 E →ₗ[ℚ] ℚ =>
    ∀ b, ChainIn {x | ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = x} b → α (boundary 2 b) = 0
  let cap := fun (j : ℕ) (β : Chain 2 E →ₗ[ℚ] ℚ) =>
    Finsupp.linearCombination ℚ (fun s : Simplex (2*j+2) E =>
      let f : C(BarySimplex 2, BarySimplex (2*j+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin 3 => (⟨i.val, by omega⟩ : Fin (2*j+3))),
          _root_.stdSimplex.continuous_map _⟩
      let g : C(BarySimplex (2*j), BarySimplex (2*j+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin (2*j+1) => (⟨2+i.val, by omega⟩ : Fin (2*j+3))),
          _root_.stdSimplex.continuous_map _⟩
      β (Finsupp.single (s.comp f) 1) • Finsupp.single (s.comp g) (1 : ℚ))
  let I := fun (l : ℕ) (c : Chain (2*l) E) => ChainIn X c ∧ IsSmoothChain c ∧ IsCycle c ∧
    ∀ η, OffDiagonalTest X d l η → period η c = 0
  let cut := fun (k : ℕ) (α : Chain 2 E →ₗ[ℚ] ℚ) =>
    Nat.rec (motive := fun i => Chain (2*(k+i)) E →ₗ[ℚ] Chain (2*k) E)
      LinearMap.id (fun i h => h.comp (cap (k+i) α))
  ∀ k m : ℕ, 0 < m → d = 2*k+(m+1) →
  ∀ α : Chain 2 E →ₗ[ℚ] ℚ, Z α → (∃ z : Chain 2 E, ChainIn X z ∧ IsSmoothChain z ∧ IsCycle z ∧ α z ≠ 0) →
  ∀ a, I (k+m) a → (∃ b, ChainIn X b ∧ boundary (2*k) b = cut k α m a) →
  let C : Set (Chain (2*(k+m)) E) :=
    {c | ∃ β, Z β ∧ ∃ u, I ((k+m)+1) u ∧ c = cap (k+m) β u}
  (primitiveChargeSpace X C).mkQ a = 0

theorem H1_of_primitiveChargeProducer (h : PrimitiveChargeProducer) :
    OMA.R_wp_hodge_conjecture_R3_H2_R2_H2_R2.H1 := by
  intro n d X hX k m hm hd α hα hz a ha hp B hclosed hcap hne
  apply primitive_detector_of_zero_pool_charge _ B hclosed _ a hne (h n d X hX k m hm hd α hα hz a ha hp)
  rintro c ⟨β, hβ, u, hu, rfl⟩
  exact hcap β hβ u hu

theorem primitiveChargeProducer_of_H1 (h : OMA.R_wp_hodge_conjecture_R3_H2_R2_H2_R2.H1) :
    PrimitiveChargeProducer := by
  intro n d X hX k m hm hd α hα hz a ha hp
  apply zero_pool_charge_of_universal_detectors _ a
  intro B hclosed hC hne
  apply h n d X hX k m hm hd α hα hz a ha hp B hclosed _ hne
  intro β hβ u hu
  apply hC
  exact ⟨β, hβ, u, hu, rfl⟩

/-- Exactly equivalent to the open primitive detection leaf, not a proof of it. -/
theorem primitiveChargeProducer_iff_H1 :
    PrimitiveChargeProducer ↔ OMA.R_wp_hodge_conjecture_R3_H2_R2_H2_R2.H1 :=
  ⟨H1_of_primitiveChargeProducer, primitiveChargeProducer_of_H1⟩

#print axioms H1_of_primitiveChargeProducer
#print axioms primitiveChargeProducer_of_H1
#print axioms primitiveChargeProducer_iff_H1
end WST.OMAPrimitiveH1Interface
