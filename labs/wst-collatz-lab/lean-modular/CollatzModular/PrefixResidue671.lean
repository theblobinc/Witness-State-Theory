-- PrefixResidue671.lean -- run 671 draft (statement-level, core-only conventions)
-- Lemma A (prefix-residue bound) and Conjecture B' (one-step-back separation)
-- as formal PROPOSITIONS. No theorem is claimed proved here; the file's role
-- is to fix the exact statements in the modular tree's language so the
-- analytic proof skeleton (run 671 STATE entry) has a compile-checked target.
import CollatzModular.CoreArith

namespace CollatzLab

/-- Prefix data for a witness word of length `k` with cumulative 2-adic
    exponent `A`, in the closed-form parametrisation: iterate
    `n_k = (3^k * n_0 + S) / 2^A`. We keep `P = 3^k`, `D = 2^A`, `S`
    as explicit naturals. -/
structure PrefixData where
  P : Nat
  D : Nat
  S : Nat

/-- The prefix residue `r` of a prefix: the least residue mod `2D`
    realising the prefix, in the Lean 067/068 direct form
    `r = (D - S) * P^{-1} mod 2D` (encoded here as the congruence). -/
def IsPrefixResidue (w : PrefixData) (r : Nat) : Prop :=
  r < 2 * w.D /\ (w.P * r + w.S) % w.D = 0 /\ (w.P * r + w.S) / w.D >= r

/-- U_Q (rational upper witness) as a cross-multiplied proposition:
    `x > U_Q(w)` for `U_Q = S / (D - P)` means `x * (D - P) > S`
    when `D > P`. -/
def GtUQ (w : PrefixData) (x : Nat) : Prop :=
  w.P < w.D /\ x * (w.D - w.P) > w.S

/-- Conjecture B' (one-step-back separation, run 670/671): for a genuine
    first-crossing word `W` of length `k >= 2` with prefix data `pre`
    (length `k-1`, sub-crossing `D' <= P'`) and full data `full`,
    the prefix residue `r` at `k-1` exceeds `U_Q(W)`.
    Statement only -- universal form OPEN. -/
def OneStepBackSeparation (pre full : PrefixData) (r : Nat) : Prop :=
  pre.D <= pre.P /\ IsPrefixResidue pre r /\ GtUQ full r

/-- Lemma A (prefix-residue bound, statement): the genuine minimal
    realizer `Rg` of a word is at least each prefix residue.
    Statement only -- proof from 067/068 machinery owed. -/
def PrefixResidueBound (pre : PrefixData) (r Rg : Nat) : Prop :=
  IsPrefixResidue pre r /\ r <= Rg

end CollatzLab
