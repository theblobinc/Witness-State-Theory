/-
Original WST specialization of the OMA R2 support reduction.
The upstream statement is used only as a type, not as a proof.
-/
import OMAReductions.R_wp_hodge_conjecture_R2

namespace WST.Hodge.FourfoldSupport
open OMA.S_wp_hodge_conjecture
open OMA.R_wp_hodge_conjecture_R2

def Supported {n : ℕ} (X : Set (HSpace n)) (c : Chain 4 (HSpace n)) (j : ℕ) : Prop :=
  ∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n j Y ∧
    ∃ a : Chain 4 (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain 5 (HSpace n), ChainIn X b ∧ boundary 4 b = c - a

def MiddleTarget : Prop :=
  ∀ (n : ℕ) (X : Set (HSpace n)), SmoothProj n 4 X →
  ∀ c : Chain 4 (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) 4, OffDiagonalTest X 4 2 ω → period ω c = 0) →
  Supported X c 2

def DivisorSupport : Prop :=
  ∀ (n : ℕ) (X : Set (HSpace n)), SmoothProj n 4 X →
  ∀ c : Chain 4 (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) 4, OffDiagonalTest X 4 2 ω → period ω c = 0) →
  Supported X c 3

def SurfaceDescent : Prop :=
  ∀ (n : ℕ) (X : Set (HSpace n)), SmoothProj n 4 X →
  ∀ c : Chain 4 (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) 4, OffDiagonalTest X 4 2 ω → period ω c = 0) →
  Supported X c 3 → Supported X c 2

theorem support_two_to_three {n : ℕ} {Y : Set (HSpace n)}
    (h : SmallSupport n 2 Y) : SmallSupport n 3 Y := by
  obtain ⟨ha, L, hL⟩ := h
  refine ⟨ha, Fin.cons (0 : Fin (n + 1) → ℂ) L, ?_⟩
  intro z hz hy
  obtain ⟨i, hi⟩ := hL z hz hy
  exact ⟨i.succ, by simpa only [Fin.cons_succ] using hi⟩

theorem middle_iff_steps : MiddleTarget ↔ DivisorSupport ∧ SurfaceDescent := by
  constructor
  · intro h
    constructor
    · intro n X hX c hc hs hz hp
      obtain ⟨Y, hYX, hY, a, ha, hac, b, hb, he⟩ := h n X hX c hc hs hz hp
      exact ⟨Y, hYX, support_two_to_three hY, a, ha, hac, b, hb, he⟩
    · intro n X hX c hc hs hz hp _
      exact h n X hX c hc hs hz hp
  · rintro ⟨hd, hs⟩ n X hX c hc hsm hz hp
    exact hs n X hX c hc hsm hz hp (hd n X hX c hc hsm hz hp)

theorem divisor_support_of_H3 (h3 : H3) : DivisorSupport := by
  intro n X hX c hc hs hz hp
  exact h3 n 4 X hX 2 3 (by decide) (by decide) (by decide)
    c hc hs hz hp (trivial_support hX 4 c hc hz)

theorem surface_descent_of_H1 (h1 : H1) : SurfaceDescent := by
  intro n X hX c hc hs hz hp h
  exact h1 n 4 X hX 2 (by decide) c hc hs hz hp h

theorem middle_of_H1_H3 (h1 : H1) (h3 : H3) : MiddleTarget :=
  middle_iff_steps.mpr ⟨divisor_support_of_H3 h3, surface_descent_of_H1 h1⟩

#print axioms middle_iff_steps
#print axioms middle_of_H1_H3
end WST.Hodge.FourfoldSupport
