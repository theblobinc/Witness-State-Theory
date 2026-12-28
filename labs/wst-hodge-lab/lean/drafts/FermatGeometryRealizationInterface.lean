/-
  Conditional bridge for the upstream FermatFourfoldHodge certificate calculus.
  No geometric realization is asserted here. Each field is an explicit
  obligation on an independently defined cycle-class representability predicate.
  This interface is intended for the collaborator's Mathlib project.
-/
import FermatFourfoldHodge

namespace FermatFourfoldHodge

structure GeometryRealizationRules (R : Nat → List Nat → Prop) : Prop where
  perm {m α β} : α.Perm β → R m β → R m α
  scale {m t α} : 0 < t → t < m → Nat.gcd t m = 1 → R m α →
    R m (α.map fun a => (t * a) % m)
  vp {m x} : 2 ≤ m → 0 < x → x < m → R m [x, m - x]
  surface {m α} : α.length = 4 → IsHodge m α → R m α
  zst {m α} : α.length = 6 → IsHodge m α → HasZeroSumTriple m α → R m α
  aokiOdd {m d a} : 3 ≤ d → d % 2 = 1 → d ∣ m → 0 < a → a < m →
    ¬ (m ∣ d * a) → R m (aokiStdOdd m d a)
  aokiEven {m d a} : 2 ≤ d → d % 2 = 0 → d ∣ m → 0 < a → a < m →
    ¬ (m ∣ d * a) → R m (aokiStdEven m d a)
  joinZero {m β γ} : R m β → R m γ → R m (β ++ γ)
  glueNonzero {m b β γ} : 0 < b → b < m →
    R m (β ++ [b]) → R m (γ ++ [m - b]) → R m (β ++ γ)
  cancelVP {m x α} : 0 < x → x < m → R m (α ++ [x, m - x]) → R m α
  descent {m d α} : 0 < d → d ∣ m → R (m / d) α → R m (α.map (d * ·))
  ascent {m d α} : 0 < d → d ∣ m → IsHodge (m / d) α →
    R m (α.map (d * ·)) → R (m / d) α

/-- This implication is conditional on all constructor-realization theorems.
    It does not discharge even one geometric obligation. -/
theorem cert_realizes_of_rules {R : Nat → List Nat → Prop}
    (rules : GeometryRealizationRules R) {m : Nat} {α : List Nat}
    (h : IsAlgCert m α) : R m α := by
  induction h with
  | perm hp _ ih => exact rules.perm hp ih
  | scale ht0 htm ht _ ih => exact rules.scale ht0 htm ht ih
  | vp hm hx0 hxm => exact rules.vp hm hx0 hxm
  | surface hl hh => exact rules.surface hl hh
  | zst hl hh hz => exact rules.zst hl hh hz
  | aokiOdd hd3 hodd hdm ha0 ham hndvd => exact rules.aokiOdd hd3 hodd hdm ha0 ham hndvd
  | aokiEven hd2 heven hdm ha0 ham hndvd => exact rules.aokiEven hd2 heven hdm ha0 ham hndvd
  | joinZero _ _ ih1 ih2 => exact rules.joinZero ih1 ih2
  | glueNonzero hb0 hbm _ _ ih1 ih2 => exact rules.glueNonzero hb0 hbm ih1 ih2
  | cancelVP hx0 hxm _ ih => exact rules.cancelVP hx0 hxm ih
  | descent hd hdm _ ih => exact rules.descent hd hdm ih
  | ascent hd hdm hh _ ih => exact rules.ascent hd hdm hh ih

end FermatFourfoldHodge
