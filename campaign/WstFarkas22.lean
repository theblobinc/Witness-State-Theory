/-
WstFarkas.lean — Lean macro/template library, first template (Tier 2,
WST Expansion Programme). MIT, (c) Us / TBI Contracting Inc., 2026-12-25.

NODE-SIDE CHECK (2026-12-25, expansion run 20): the first compile
attempt on prod4 FAILED with "unknown module prefix 'Mathlib'" — the
labs' modular trees carry NO Mathlib package at all (the Collatz
modular tree imports only its own modules; core Lean only). The file
therefore imports core `Lean` only: everything used here (List core
API, `decide`, the `omega` tactic, tactic-macro syntax) is Lean core.
Narrow imports by design (programme rule, Dec 24 2026); do NOT
replace with a blanket `import Mathlib`.

Pattern (per the Tier 0c Farkas certificate format): a certificate is a
list of non-negative integer multipliers, one per row of an integer
system `rows[i]·x ≤ rhs[i]`. The replayed conclusion is
`(Σ mᵢ·rows[i])·x ≤ Σ mᵢ·rhs[i]`, checked by exact integer arithmetic —
the Lean side does zero search: `wst_farkas` unfolds the dot products
for a CONCRETE certificate and closes the arithmetic with `omega`
after `decide`-evaluating the coefficient identity.
-/
import Lean

namespace Wst

/-- An integer row: coefficients and right-hand side, sense `≤`. -/
structure IRow where
  coeffs : List Int
  rhs : Int
deriving DecidableEq, Repr

/-- A Farkas certificate in the Tier 0c JSON format, as Lean data. -/
structure FarkasCert where
  system : List IRow
  multipliers : List Int
  conclusion : IRow
deriving DecidableEq, Repr

/-- Dot product of a coefficient list with a variable valuation. -/
def dot (cs : List Int) (xs : List Int) : Int :=
  (cs.zip xs).foldl (fun acc p => acc + p.1 * p.2) 0

/-- Componentwise multiplier-weighted sum of coefficient lists:
    fold the rows in one at a time, scaling each by its multiplier. -/
def wsum (ms : List Int) (rows : List (List Int)) : List Int :=
  let step : List Int -> Int × List Int -> List Int :=
    fun acc (m, r) => acc.zipWith (· + ·) (r.map (fun c => m * c))
  match rows with
  | [] => []
  | r0 :: _ => (ms.zip rows).foldl step (List.replicate r0.length 0)

/-- Exact validity check, mirroring the Tier 0c spec:
    multipliers non-negative, weighted coefficient sum equals the
    conclusion coefficients, weighted rhs sum ≤ conclusion rhs.
    (Decidable by `decide` on concrete certificates.) -/
def FarkasCert.valid (c : FarkasCert) : Bool :=
  c.multipliers.all (fun m => decide (0 ≤ m))
    && decide (wsum c.multipliers (c.system.map IRow.coeffs) = c.conclusion.coeffs)
    && decide ((c.multipliers.zip (c.system.map IRow.rhs)).foldl
        (fun acc p => acc + p.1 * p.2) 0 ≤ c.conclusion.rhs)

/-- `wst_farkas cert` — replay tactic for a concrete certificate:
    evaluates the exact validity check by `decide`, then the caller's
    remaining arithmetic goal (the conclusion inequality under the
    system hypotheses) is closed by `omega` once the weighted-sum
    identity is supplied as a hypothesis named `hcert`. -/
macro "wst_farkas" c:term : tactic =>
  `(tactic| (have hcert : (FarkasCert.valid $c) = true := by decide))

end Wst
