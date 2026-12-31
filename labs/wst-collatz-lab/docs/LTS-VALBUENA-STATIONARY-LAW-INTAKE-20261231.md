# Valbuena stationary-law intake — source, exact statement, and relation to the consumed assumption

Dec 31, 2026 (America/Whitehorse). Intake lane for the log-rigidity review
(`docs/REVIEW-CHATGPT-LOG-RIGIDITY-20261231.md`; branch record
`docs/DENSITY-ROUTE-BRANCH-20261231.md` §12). Sibling intake:
`docs/LTS-VALBUENA-BASIN-DENSITY-INTAKE-20261231.md`.
**Status of everything below: PEER / EXTERNAL CLAIM, unrefereed, NOT qualified
by Us.** No downloaded code was executed and no Lean was compiled in this
lane; the paper was read as text (its .tex source and the PDF title page).

## 1. Canonical source location (retrieved Dec 31, 2026)

- **Primary:** GitHub repository `x1xhlol/collatz-two-coordinate-obstruction` —
  https://github.com/x1xhlol/collatz-two-coordinate-obstruction — the same
  repository and the same commit `a7275d5a73814d3d9a400c6fe6577de9542b03a3`
  (branch `main`) as the basin-density intake. The pointer is the one given
  in the consuming document
  (`docs/CHATGPT-TRIADIC-LOG-HARMONIC-RIGIDITY-20261231.md`, "Input and scope").
- **Paper:** "A positive semicontinuous density for the Syracuse stationary
  law", Lucas Valbuena, dated **8 October 2026**. In-repo files:
  `paper/positive-stationary-envelope.pdf` (100,067 B, sha256
  `8525cef1cda701874bcea9115670bab915091b0a1e5959b87a44a7c23493388f`) and
  `paper/positive-stationary-envelope.tex` (22,670 B, sha256
  `522693c1f61c233f56f7d95e31c58a266ee81729d3628f2656f55a418cd01a78`).
  Licence: CC BY 4.0 (paper and source); original accompanying code MIT.
- **Corpus copy:** WCAS corpus
  `imported-papers-20261231/valbuena-syracuse-stationary-law-20261008/`
  (PDF + .tex + MANIFEST.md), sha-verified on read-back.

## 2. The stationary-density theorem AS PUBLISHED

Setting (§1 of the paper): lambda is additive Haar probability on Z_3,
U = Z_3^units, lambda(U) = 2/3. The Syracuse stationary measure mu is the
law of X = sum_{j>=0} 3^j 2^{-(a_1+...+a_{j+1})} with independent exponents
P(a_i = a) = 2^{-a} (a >= 1) — i.e. the stationary probability for the
random affine chain x -> (3x+1)/2^a with weights 2^{-a}, exactly the chain
the rigidity derivation uses. The paper constructs
E(x) = sup_k inf{ g(n) : n >= 1, n = x mod 3^k }, where g is the arithmetic
trace g(N) = delta · G_N · N · D_N of the companion basin paper
(delta = (1/2) log(4/3), G_N the cycle factor, D_N the first-hit density).

**Theorem 1 (`thm:envelope`).** The function E satisfies:
(1) E is lower semicontinuous, integral of E against lambda is 1, and
mu = E·lambda.
(2) E vanishes on 3Z_3, and there is one constant c > 0 such that
E(x) >= c for **all** x in U.
(3) E(n) = g(n) at every positive integer, including periodic integers.
(4) E is the greatest such density: any lower semicontinuous h with
h·lambda = mu satisfies h <= E everywhere.

**Corollary (`cor:cylinders`).** With p_k(b) = mu{x : x = b mod 3^k},
p_k(b) >= c·3^{-k} for every k >= 1 and every unit class b; the minimum
unit atom m_k satisfies c·3^{-k} <= m_k <= (3/2)·3^{-k}, so
(-log m_k)/(k log 3) -> 1 (the exponent-one asymptotic for Tao's 2020
minimum-cylinder question).

The theorem is **proved in the paper** (envelope construction, the
inverse-layer bound, and a normalization argument), not cited from
elsewhere. Two further corollaries record that E = infinity on a dense
Haar-null G_delta subset of U, and Cesàro convergence of the integer
cylinder densities rho_k(n) to g(n).

## 3. Does the published theorem imply the consumed assumption?

**Yes — and it is strictly stronger.** The rigidity derivation consumes
exactly: the stationary probability pi is equivalent to Haar measure
restricted to the units (mutual absolute continuity on U), with pi
supported on U. The published theorem gives mu = E·lambda with E = 0 off
U and E >= c > 0 at **every** point of U (a pointwise uniform lower bound
for the canonical lower semicontinuous representative, not merely an
almost-everywhere statement). Equivalence on U follows immediately:
for A subset of U, mu(A) = 0 iff lambda(A) = 0, since c·lambda(A) <=
mu(A) and mu << lambda with an integrable density. The derivation needs
nothing about the magnitude of c, matching the consuming document's own
statement of what it uses.

## 4. Dependence and qualification status (recorded precisely)

- The paper's proof **imports arithmetic inputs from the companion
  basin-density paper** [Basins]: in particular the uniform integer floor
  g(n) >= c_0 > 0 for 3 ∤ n (its eq. `integer-floor`, which is where the
  constant c comes from) and the Cesàro input for the cylinder densities
  (eq. `cesaro-input`). The paper states that the basin paper's upstream
  inputs in turn include "the separate constructions of Mazur and Said
  Duran described there". This stationary-law leaf is therefore **not
  independent of the basin-density development**: qualifying the basin
  paper's inputs is necessary for it, but not sufficient — the envelope
  construction and normalization argument are this paper's own additional
  unrefereed content.
- The paper reports an accompanying Lean development (namespace
  `CollatzCanonical.IntegerStationaryEnvelope`; 1,620 modules in the
  source closure, kernel-checked, only the standard axioms permitted) —
  the **author's claim**, not verified by Us in this lane.
- Scoping (the consuming author's own, preserved): this theorem is a
  **separate unqualified external leaf used only for the rigidity
  obstruction**. It is not a prerequisite for any existing closure route
  in the density branch, and it must not be added to the main closure
  route as an assumed fact.
