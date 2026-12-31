# Valbuena basin-density intake — source, exact statements, and the seed constant K_seed

Dec 31, 2026 (America/Whitehorse). Intake lane for the density route (branch record:
`docs/DENSITY-ROUTE-BRANCH-20261231.md`; sibling intake: `docs/LTS-MAZUR-LAU-DENSITY-INTAKE-20261231.md`;
consuming reduction: `docs/CHATGPT-DENSITY-COMPONENT-RECIPROCAL-20261231.md`).
**Status of everything below: PEER / EXTERNAL CLAIM, unrefereed, NOT qualified by Us.**
No downloaded code was executed and no Lean was compiled in this lane; statements were
extracted by reading the primary source (paper .tex/PDF, repo README, theorem-to-Lean
map, and the Lean definition files as text).

## 1. Canonical source locations (retrieved Dec 31, 2026)

- **Primary:** GitHub repository `x1xhlol/collatz-two-coordinate-obstruction` —
  https://github.com/x1xhlol/collatz-two-coordinate-obstruction — "Uniform lower bounds
  for Collatz predecessor densities: paper, Lean proofs, and pinned verification records."
  Intaken at commit `a7275d5a73814d3d9a400c6fe6577de9542b03a3` (branch `main`; fetched as a
  codeload tarball on prod3; tarball 45,899,388 B, sha256
  `35675565d5c33fb6af93b3e05bbf304aacd96fced738e3d8dd6f22b7806db562`). The repo maintains
  FOUR papers by Lucas Valbuena with Lean sources and verification records; the basin
  paper is `paper/tao-basin-densities.tex` / `.pdf`, its theorem-to-Lean map is
  `paper/basin-lean-claims.md`.
- **Paper:** "Collatz basin densities and canonical traces from first-passage
  stabilization", Lucas Valbuena, dated **7 October 2026** on its title page.
- **Secondary archive:** Zenodo record 23025885 (DOI archive of the same repo),
  version 2026.09.28.5, published Sep 28, 2026 — an EARLIER three-paper state
  (two-coordinate obstructions; equal-height runs; basin densities). Recorded for
  provenance; the GitHub HEAD above is the intake source.
- **Secondary literature surface:** rStation Collatz papers by other authors
  (e.g. "The sharp tail of Collatz predecessor densities at ordinary integer targets",
  "First-landing bounds and canonical inverse laws for Collatz") cite this paper as
  "Lucas Valbuena, Collatz basin densities and canonical traces from first-passage
  stabilization, author preprint, 2026" and use its density-existence/component
  machinery. These are third-party uses, not independent verification.

## 2. The statements AS PUBLISHED (paper .tex, verbatim content)

Conventions (§1): the map is the **shortcut Collatz map**
T(x) = x/2 if x is even, (3x+1)/2 if x is odd, on positive integers. The basin is
B_N = {q ≥ 1 : T^j(q) = N for some j ≥ 0}, and d_N is its **natural density over all
positive integers** (the paper proves the natural density exists for every fixed basin
and equals the logarithmic density; natural = logarithmic is part of the development,
via Mazur's natural-counting transport).

**Main theorem** (`thm:ct-inverse-linear-basin-floor`): "For every positive integer N
prime to three, d_N ≥ 3/(128·K_seed·N). The constant K_seed is independent of N."
Abstract form: "Every fixed shortcut Collatz basin has a natural density d_N. We prove
the uniform lower bound d_N ≥ 3/(128 K_seed N) for all positive targets prime to three,
where K_seed is one fixed positive integer." The bound covers **periodic targets too**
("without a restriction to nonperiodic targets"); it is the uniform inverse-linear form
proposed by Wirsching. Proof inputs as credited by the paper: Mazur's weighted inverse
(predecessor) construction, Said Duran's coalescence theorem (Gao's conjecture), Tao's
first-passage stabilization, and a periodic averaging argument.

**Ordinary-map version** (`prop:ct-ordinary-inverse-linear-floor`): for every positive
integer a, the ordinary predecessor set P_C(a) = {n ≥ 1 : Col^j(n) = a for some j ≥ 0}
(Col the unaccelerated Collatz map) has a natural density d_C(a), and if 3 ∤ a then
d_C(a) ≥ 3/(128·K_seed·a) — the SAME constant. Eventual counting form: for all
sufficiently large cutoffs X, #{1 ≤ n < X : n ∈ P_C(a)} ≥ 3X/(256·K_seed·a).

**Companion floor** (`prop:ct-uniform-canonical-floor`): the weighted first-hit density
D_N ≥ 3/(128·K_seed·P_0·N) and the canonical trace g(N) ≥ 3δ/(128·K_seed·P_0) > 0 for
all N ≥ 1 with 3 ∤ N (P_0, δ the paper's fixed normalizing constants).

The paper states plainly that it does **not** prove the Collatz conjecture: "The
equivalent global condition and the exclusion of additional cycles remain open."

## 3. Differences from the relayed version (ChatGPT session via Hugh, Dec 31, 2026)

The relayed bound — d_a ≥ 3/(128·K_seed·a) for 3 ∤ a, K_seed a fixed positive integer
independent of a — **matches the published statement**. Four precisions the relay did
not carry, none of which changes the bound:

1. **Map convention.** The headline theorem is stated for the **shortcut** map's basin
   B(a). The ordinary-map predecessor density the ChatGPT reduction consumes is a
   separate proposition in the same paper, with the **same** constant — so the
   reduction's input exists as published, but citations should name
   `prop:ct-ordinary-inverse-linear-floor`, not the main theorem.
2. **Density existence is for every target**, including multiples of three and periodic
   targets; only the lower bound is restricted to 3 ∤ a.
3. **K_seed is not an unspecified existential.** It is a fully explicit closed-form
   definition (§4 below). What the source withholds is only its *numerical evaluation*:
   "The constants are defined by fixed Lean choices; no numerical value or uniform
   finite-cutoff estimate is asserted" (repo README); "It is not a numerically evaluated
   constant or a claimed effective procedure for producing a cutoff for each target"
   (paper, §sec:ct-new-formal-scope).
4. **Lean status.** "Reports Lean verification" is accurate as published, with the
   scope in §5: the extension's audit is complete per the repo's own records, but the
   native/library closure was authenticated-and-reused, not freshly rebuilt end-to-end,
   and none of it has been replayed by Us.

## 4. K_seed — definition, and what a value would take (lane D2 specification)

Paper (§"A bounded inverse seed", eq. `eq:ct-seed-multiplier`):
**K_seed = 4^{(L+3)·3^{q_0} + 1}**, where L ≥ 1 and q_0 ≥ 1 are fixed integers coming
from Mazur's predecessor construction (a seed threshold L, a residue level q_0 with a
fixed unit residue y_0 mod 3^{q_0}). The formal construction fixes **L = 16^b with
b = 2^80**, and q_0 = "the backward conductor at its fixed initial marked generation".

Lean chain (paper §sec:ct-new-formal-scope, verified against the sources as text;
namespace `CollatzCanonical.BoundedInverseSeed`, file
`formal-periodic-census/source/BoundedPredecessorDensity.lean`):

```
b      := predecessorSeedBase = 2^80
C      := explicitSyracuseMixingCoefficient
G      := explicitLogarithmicSeedGeneration b C = 20000 * (Nat.clog 2 (explicitCoreEnvelope b C) + 64)
k0     := explicitSeedFloor b G / 4                      (natural-number division)
q0     := ndRootCoreBackwardConductor b k0 G
L      := 16^b
K_seed := predecessorSeedMultiplier = frozenSeedHeightMultiplier b k0 G
       := 4^((16^b + 3) * 3^(ndRootCoreBackwardConductor b k0 G) + 1)
```

Component definitions (in `formal-basins-native/source/Erdos1135Predecessor/ND/PositiveDensity/`):
- `explicitCoreEnvelope b C = 2^467 * b * 16^b * (C + 1)` — closed form
  (`ExplicitVariationBudgets.lean`).
- `explicitSeedFloor b` is the recursion floor(0) = b, floor(n+1) = floor(n) +
  floor(n)/100, with the proved bounds b ≤ explicitSeedFloor b n ≤ b·2^n
  (`ExplicitFrozenCoreSeed.lean`; file header notes it was adapted from Mazur's
  predecessor-density source package).
- `ndRootCoreBackwardConductor (b k : ℕ) : ℕ → ℕ` is the recursion conductor(0) = k,
  conductor(n+1) = ndGeom2ShiftedWideSymmetricHorizon b + conductor(b + b/100, k, n)
  (`Geom2ShiftedWideSymmetricCoreBackwardMean.lean`) — a plain structural recursion.
- `C = explicitSyracuseMixingCoefficient = explicitSection6MixingCoefficientAt
  explicitRenewalPrimitiveCoefficient`, and `explicitRenewalPrimitiveCoefficient =
  explicitRenewalPrimitiveCoefficientAt numericalExponentGuard (2^80)`; both are
  `@[irreducible]` definitions, and the paper warns: "Some defining constants use
  classical choice; the Lean definitions are noncomputable."

**No numerical value or bound for K_seed is given anywhere in the source.**
Scale, from the definitions alone: 16^b = 16^(2^80) already has ≈ 1.5×10^24 decimal
digits; clog 2 (explicitCoreEnvelope b C) ≈ 2^82 + log2(C+1) + 547, so G ≈ 20000·2^82;
q_0 is the output of a G-step recursion and explicitSeedFloor b G ≤ b·2^G. K_seed's
number of decimal digits is on the order of (16^(2^80))·3^{q_0} — a value cannot be
written down, and even q_0 cannot be obtained by naive recursion (G ≈ 10^29 steps).

**D2 specification (what would produce a value or a usable bound):**
1. Unfold the two `@[irreducible]` mixing definitions and determine whether C reduces
   to a closed-form numeral (the coefficient has an explicit algebraic form,
   cf. `coefficient_cast` in `ExplicitNumericalSyracuseMixing.lean`) or is genuinely
   choice-dependent; if the latter, extract a rigorous upper bound C ≤ C̄ from the
   monotonicity-threshold construction instead.
2. With C̄ in hand, every remaining step is a closed-form or monotone recursion, so a
   rigorous closed-form **upper bound** K_seed ≤ K̄ follows: envelope by its formula,
   G by clog monotonicity, explicitSeedFloor by its proved b·2^G bound, the conductor
   by G × (max horizon along the b-orbit b ← b + b/100, itself ≤ a closed-form
   majorant), and K_seed by monotonicity of the final formula. An upper bound is the
   useful direction: it weakens but makes fully explicit the sufficient constant
   3/(128·K̄) in the density floor, and hence the constant in the component reduction.
3. Exact evaluation is NOT a D2 goal: it is infeasible at these scales, and the source
   itself claims no effective procedure.

## 5. Lean status AS PUBLISHED (not replayed by Us)

- Main theorem: `CollatzCanonical.PeriodicCensusFloor.actual_basin_polynomial_lower_density`
  in `formal-periodic-census/source/ActualBasinPolynomialFloor.lean`. Verbatim statement:
  `theorem actual_basin_polynomial_lower_density {N : ℕ} (hN : 0 < N) (hunit : N % 3 ≠ 0) :
  3 / (128 * (predecessorSeedMultiplier : ℝ) * (N : ℝ)) ≤ actualBasinDensity N`.
  The theorem-to-Lean map (`basin-lean-claims.md`, item 22) marks it **Complete**, with
  the literal hypotheses `0 < N` and `N % 3 != 0`, and notes K_seed is
  `predecessorSeedMultiplier`, "a fixed positive choice-defined natural number, not an
  evaluated numerical constant". The paper contains 31 numbered results with
  accompanying Lean statements.
- Toolchain pins for the six basin-paper bundles (repo README): **Lean 4.30.0-rc2**,
  toolchain commit `3dc1a088b6d2d8eafe25a7cd7ec7b58d731bd7cc`, **Mathlib
  `5450b53e5ddc75d46418fabb605edbf36bd0beb6`**. (Our fleet pin is Lean 4.35.0 / Mathlib
  56a00585 — qualification will be a cross-version port, as with Mazur/Lau.)
- Audit scope as published: native foundation 1,602 Lean modules, recorded audit of
  1,787 declarations; the density extension freshly compiles 51 application modules
  (26-module compatible Gao closure, 14 bounded-seed modules, 11 new density modules),
  audit covering all 1,697 compiled constants, each application module individually
  kernel-checked (leanchecker); the 1,458 required native triples were authenticated
  against the pinned native manifest and replay record before/after — i.e. **reuse
  authenticated, not a fresh rebuild of the full closure**. Logical dependencies use
  only `propext`, `Classical.choice`, `Quot.sound` (no sorryAx claimed). The paper
  discloses automated proof development and review; it is not external peer review.

## 6. How the consuming reduction uses it

`docs/CHATGPT-DENSITY-COMPONENT-RECIPROCAL-20261231.md` consumes the **ordinary-map**
density d_a (its B(a) is defined with the ordinary Collatz map) together with Mazur's
q(M) → 0: components get natural densities summing to 1, each component of minimum r
contains a target a with 3 ∤ a and r ≤ a ≤ 2r, hence d(C) ≥ 3/(256·K_seed·r), giving
q(M) ≥ (3/(256·K_seed))·Σ_{r ≥ M} 1/r over component minima, N·q(N) ≥ 3/(256·K_seed)
for a least counterexample N, and the sufficient closure criterion M·q(M) <
3/(256·K_seed) for all M ≥ B over a verified cutoff B. The published ordinary-map
proposition (§2) supplies exactly the input this derivation needs, at the same
constant. All of it remains conditional on independent qualification of this intake
(lane D1) and on an explicit bound for K_seed (lane D2, §4).

## 7. Intake

WCAS corpus, `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261231/valbuena-basin-densities-20261007/`
(fetched on prod3 from the GitHub codeload tarball, staged via the recurrence share,
sha-verified by read-back on prod4):
- `tao-basin-densities.pdf` — 292,454 B — sha256 `eba6e34319e3f42c0ca2748b81349d808abbbcacdcd3bf38d9f946936eab13d3`
- `tao-basin-densities.tex` — 125,523 B — sha256 `fa4e6c790002bdbb32c1679eb0b833574e110f0462f16a0e2303594137822850`
- `basin-lean-claims.md` — 44,854 B — sha256 `03ee66ad959fbabeff1c1a25facd81b1d023ee51a3fd128e3c9ee86f0f06039f`
- `README.md` — 19,794 B — sha256 `76baa5a375c09a8f4cbcc043cd0057d2b69103224a14854070c98342a3f6c257`
- `MANIFEST.md` in the same folder carries the per-source provenance.
