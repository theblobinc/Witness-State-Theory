import HodgeConjecture.OMAR2Reduction
import OMAReductions.R_wp_hodge_conjecture_R2

/-! A concrete connection between the collaborator's abstract support
system and the OMA homological statement. The three geometric R2
hypotheses remain explicit; the zero/top cases use upstream lemmas. -/
namespace WST.Hodge.ExternalOMAAdapter

open OMA.S_wp_hodge_conjecture

structure Input (n d k : Nat) where
  X : Set (HSpace n)
  smooth : SmoothProj n d X
  c : Chain (2 * k) (HSpace n)
  carried : ChainIn X c

def IsHodge {n d k : Nat} (x : Input n d k) : Prop :=
  IsSmoothChain x.c ∧ IsCycle x.c ∧
    ∀ ω : AmbientForm (HSpace n) (2 * k),
      OffDiagonalTest x.X d k ω → period ω x.c = 0

def Represented {n d k : Nat} (x : Input n d k) (j : Nat) : Prop :=
  ∃ Y : Set (HSpace n), Y ⊆ x.X ∧ SmallSupport n j Y ∧
    ∃ a : Chain (2 * k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn x.X b ∧
        boundary (2 * k) b = x.c - a

def concreteSystem
    (h1 : OMA.R_wp_hodge_conjecture_R2.H1)
    (h2 : OMA.R_wp_hodge_conjecture_R2.H2)
    (h3 : OMA.R_wp_hodge_conjecture_R2.H3) :
    HodgeConjecture.OMAR2.R2System where
  State := Input
  HodgeCycle := fun _ _ _ x => IsHodge x
  Cycle := fun _ _ _ x => IsCycle x.c
  hodgeCycle_is_cycle := by
    intro n d k x h
    exact h.2.1
  Supports := fun _ _ _ x j => Represented x j
  zero_case := by
    intro n d x h
    exact OMA.R_wp_hodge_conjecture_R2.zero_case n d x.X x.smooth x.c x.carried h.1
  top_case := by
    intro n d k x h
    exact OMA.R_wp_hodge_conjecture_R2.trivial_support x.smooth (2 * k) x.c x.carried h.2.1
  H1 := by
    intro n d k x hk h hs
    exact h1 n d x.X x.smooth k hk x.c x.carried h.1 h.2.1 h.2.2 hs
  H2 := by
    intro n d k x hk hd hc
    exact h2 n d x.X x.smooth k hk hd x.c x.carried hc
  H3 := by
    intro n d k j x hk hjd hjk h hs
    exact h3 n d x.X x.smooth k j hk hjd hjk x.c x.carried h.1 h.2.1 h.2.2 hs

theorem conditional_oma_target
    (h1 : OMA.R_wp_hodge_conjecture_R2.H1)
    (h2 : OMA.R_wp_hodge_conjecture_R2.H2)
    (h3 : OMA.R_wp_hodge_conjecture_R2.H3) :
    type_of% @OMA.S_wp_hodge_conjecture.main := by
  intro n d X hX k hk c hcX hcS hcC hper
  let x : Input n d k := ⟨X, hX, c, hcX⟩
  have hx : IsHodge x := ⟨hcS, hcC, hper⟩
  exact HodgeConjecture.OMAR2.target_of_R2 (concreteSystem h1 h2 h3) n d k x hk hx

#print axioms conditional_oma_target

end WST.Hodge.ExternalOMAAdapter
