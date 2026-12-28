import Mathlib

/-!
# Kalmár prime-grid theorem target

This is the exact proposition to prove once the univariate-to-bivariate
recurrence bridge is in place.  It is intentionally a *definition of the
target*, not a theorem asserting the target.
-/

namespace WST.Hodge.KalmarPrimeGrid

def signedEvalPrimeGridTarget
    (K : ℕ → ℤ) (p q i j : ℕ) : Prop :=
  K (p ^ i * q ^ j) =
    (if i = 0 then (1 : ℤ) else 1 - (p : ℤ)) *
    (if j = 0 then (1 : ℤ) else 1 - (q : ℤ))

end WST.Hodge.KalmarPrimeGrid

/-!
To instantiate this target against the existing WST recurrence after importing
`HodgeKalmarTwistedRecurrence`, use:

  WST.Hodge.KalmarPrimeGrid.signedEvalPrimeGridTarget
    (fun n => WST.Hodge.KalmarTwist.eval (-1) n) p q i j

The prime assumptions are `hp : p.Prime`, `hq : q.Prime`, and
`hcop : Nat.Coprime p q`.  No proof of this target is supplied in this file.
-/
