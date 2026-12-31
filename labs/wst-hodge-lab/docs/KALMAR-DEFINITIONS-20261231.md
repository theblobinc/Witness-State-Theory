# KALMAR DEFINITIONS EXTRACTION — the in-tree Kalmar family read for the nested-radical formula's missing definitions (Dec 31, 2026)

**Work_id:** `hodge-kalmar-definitions-20261231`
**Status:** READING ONLY. No compiles, no edits to peer material, no verification claims. Everything extracted here is a PEER definition or peer statement (Kelava / PhantasticUniverse / rationalhodge side), recorded with attribution. A definition found is a peer definition, not a result of Us.
**Question answered:** the intake record `docs/INTAKE-KALMAR-NESTED-RADICALS-20261231.md` (§3) listed seven things the hand-drawn formula does not determine. This record reads the in-tree Kalmar family for those seven items and reports, item by item, what the family already answers and what only the authors can supply.

## 0. Scope searched (stated so ABSENT verdicts carry their scope)

Read in full:

- `lean/merged/Kalmar.tex` (19,579 B, 409 lines) — the family's merged write-up, "Weighted Kalmár arithmetic, K3 geometry and period certificates".
- `lean/drafts/HodgeKalmarTwistedRecurrence.lean` (7,033 B), `lean/drafts/HodgeKalmarBoundaryConvolution.lean` (7,373 B), `lean/drafts/HodgeKalmarPrimeGridCandidate.lean` (2,378 B), `lean/drafts/HodgeKalmarPrimeGridTarget.lean` (895 B). (Byte-identical merged copies under `lean/merged/sources/lean/drafts/`; two `.backup-dev-rpc-*` partial copies not separately read.)
- `lean/imported/rationalhodge/KalmarTotientPathCert.lean` (1,290 B, read in full) and `lean/imported/rationalhodge/FermatKalmarRemainderAllDim.lean` (203,440 B; declaration inventory and term searches — its content is Fermat Hodge-character lists γ and a pivot-remainder theorem; no P-family, radical, or transcendence material, confirmed by the family-wide term searches below).
- `src/kalmar_*.py` / `src/kalmar_*.cpp` (the lab-side source family, ~20 files) and `src/imported/rationalhodge/` Kalmar files (13 files, incl. `glove/kalmar_totient_path_finder.py`), via the term searches below plus spot reads of every hit.
- `docs/KALMAR_*.md` (the family's documentation layer, ~28 files, incl. the files `Kalmar.tex` cites as `\source{}`), via the term searches below.

Term searches run over ALL of the above (find by `*kalmar*` name under `lean/`, `src/`, `docs/`): `P_{` (fixed string), `P_`, `transcend*`, `nested`, `radical`, `sqrt`, `irrational*`, `Lindemann`, `nthroot` / `th root`, `omega`. Every hit was read in context. Per-item search scopes are repeated under each verdict.

## 1. What the Kalmar family actually defines (its own content, for reference)

The family's subject, in its own words, is **weighted Kalmár arithmetic**: for Euler's totient φ, a twist z ∈ ℤ, and n > 1,

- K_z(0) = 0, K_z(1) = 1, K_z(n) = z · Σ_{d | n, d > 1} φ(d) · K_z(n/d) — `Kalmar.tex` lines 3–8; the same recurrence as Lean `WST.Hodge.KalmarTwist.eval` in `HodgeKalmarTwistedRecurrence.lean`.
- At z = −1: K_{−1}(n) = Σ_{d | n} d·μ(d) = ∏_{p | n} (1 − p) — `Kalmar.tex` lines 9–16; Lean `eval_neg_one_prime_product` in the same draft.
- The **prime grid**: for distinct primes p, q, the values c_{ij}(z) = K_z(p^i q^j) — `Kalmar.tex` line 25. The grid's proposed boundary values are (1 if i = 0 else 1 − p)·(1 if j = 0 else 1 − q): Lean `boundaryFactor` / `boundaryCandidate` in `HodgeKalmarPrimeGridCandidate.lean`, and the target predicate `signedEvalPrimeGridTarget` in `HodgeKalmarPrimeGridTarget.lean`, whose closing comment records the intended hypotheses verbatim: "The prime assumptions are `hp : p.Prime`, `hq : q.Prime`, and `hcop : Nat.Coprime p q`."
- The **signed Kalmár boundary**: the formal series G_p(X) = (1 − X)/(1 − pX) with coefficients φ(p^n), and its inverse A_p(X) = (1 − pX)/(1 − X) with coefficients 1 in degree zero and 1 − p in every positive degree — header comment of `HodgeKalmarBoundaryConvolution.lean`, with the two-variable coefficient identity `kalmar_boundary_convolution`.
- Nine conductor models on the prime pairs (2,3), (2,5), (2,7), (2,11), (2,19), (3,7), (3,19), (5,7), (5,11), giving K3 double covers S : w² = F, period integrals, Picard–Fuchs operators of orders 20 and 32, vanishing-cycle and Picard-rank material — `Kalmar.tex` lines 33–51 and following subsections.

That is the family's "combinatorics": a totient recurrence, its prime-power grid, and the boundary coefficient data. No other subject is defined anywhere in the family.

## 2. Item-by-item match against the intake's needs list (intake §3, items 1–7)

### Item 1 — The P_X family and its two-glyph subscripts (Xα, Xβ, X7, X0): **ABSENT**

- The fixed string `P_{` occurs in **zero** files in the searched scope (drafts, merged copies, imported Lean, all `src/kalmar_*` and `src/imported/rationalhodge/` Kalmar files, and `docs/KALMAR_*.md`). There is no P-indexed family, no member P_{Xα}, and no two-glyph subscript convention anywhere in the family.
- The letter P does occur, with two unrelated meanings, neither of them an indexed family: (a) `Kalmar.tex` line 53, "Put P = F/(x²y²)" — a Laurent polynomial built from the grid polynomial F; (b) `Kalmar.tex` line 267 and the height subsection, "a non-torsion Jacobian section P" with height h(P) — an elliptic-curve section. Neither has subscripts, members, or a range for X.
- The family's actual indexed objects are K_z(n) (one natural-number argument, one integer twist) and c_{ij}(z) = K_z(p^i q^j) (two exponent indices over two fixed primes). If the formula's P_{Xα} is a renaming of one of these, the family itself never says so.

### Item 2 — Primality and what "modular" constrains: **PARTIALLY answered**

- Answered by the family: its primes are ordinary primes p, q, taken distinct and coprime — `HodgeKalmarPrimeGridTarget.lean` closing comment (quoted in §1); `HodgeKalmarBoundaryConvolution.lean` header, "For a prime p…"; `Kalmar.tex` line 25, "For distinct primes p, q…", and line 51, "Common prime factors with a Fermat conductor only select candidates." The nine conductor pairs (§1) are the family's concrete prime data.
- Not answered: nothing in the family makes a root index or a radicand prime, and nothing attaches the word "modular" to radicals. The word "modular" occurs in `Kalmar.tex` only in "Exact nonzero modular minors certify the requisite ranks in all nine cases" (line ~108) — finite-field rank certificates, unrelated to the formula. Patrick's "uncommon prime factors" has no counterpart definition; the family's prime factors are the ordinary distinct prime divisors in ∏_{p | n} (1 − p).

### Item 3 — N: **PARTIALLY answered (three defined uses; none is the formula's, identifiably)**

`Kalmar.tex` defines or uses N in exactly three ways:

- (a) The logarithm of unipotent monodromy at the Type III Kulikov degeneration: "Its logarithm of unipotent monodromy has N³ = 0, rk N = 2, rk N² = 1" (Critical-fibers subsection, ~line 149), with the anti-invariant weight ranks (1, 18, 1).
- (b) As a truncation index in the period tail bound: |I(t) − Σ_{n=0}^N … | ≤ |t|^{N+1}/(1 − |t|) for |t| < 1 (~lines 62–66).
- (c) Subscripted components N_F, N_0, D_0 in the critical-fiber elimination formulas (~lines 128–135).

None of the three is a normalising scalar dividing a quotient of radicals, and the drafts and sources define no other N. Which (if any) of these the formula's denominator N is, only the authors can say.

### Item 4 — ω and the limit (which variable tends to it): **ABSENT**

- ω occurs in the family exactly once as a symbol: `Kalmar.tex` line 194, "use ω = dy/w and η = h·dy/w" — a differential form on the genus-one fiber, not a limit target. Every Lean occurrence of "omega" is the `omega` tactic. No limit-to-ω, and no limit with an unspecified tending variable, appears anywhere in the searched scope.
- The family's actual limit-type statements are series convergence statements (the Dirichlet series Σ K_1(n)/n^s for Re(s) > α, `Kalmar.tex` lines 28–32) and the period tail bound of item 3(b). Neither supplies the formula's lim_{→ω}.

### Item 5 — The ∂ operator (mixed partial? Jacobian ratio? authors' notation?): **PARTIALLY answered**

- The family does contain a genuine partial-derivative apparatus, but over different variables: in `Kalmar.tex` lines 68–79, the period I(a) is a function of the Laurent coefficient variables a = (a_{ij}), and the text states exact identities among its partials — equal pairwise exponent sums give equal second partials ∂_{a_{ij}}∂_{a_{kl}} I, the Euler identity Σ_{ij} a_{ij} ∂_{a_{ij}} I = −½ I, and the two torus identities Σ i·a_{ij} ∂_{a_{ij}} I = 0 and Σ j·a_{ij} ∂_{a_{ij}} I = 0. The Picard–Fuchs operators are likewise written in ∂_z (lines ~100–110).
- What does not appear: any partial derivative with respect to a family member (there is no P family to differentiate — item 1), and any fourfold-partial-over-a-bar notation. So the family's partials are derivatives of a period with respect to polynomial coefficients; whether the formula's ∂/∂P_{Xα}… denominator is meant in that spirit, the family does not say.

### Item 6 — The claimed transcendence improvement (quantity, from what bound to what bound): **ABSENT**

No statement of a transcendence improvement — no quantity claimed transcendental by this method, no irrationality or transcendence measure, and no before/after bound pair — exists anywhere in the searched scope. The strings "transcendence measure" and "irrationality" have **zero** hits family-wide. Every occurrence of the stem `transcend*` in the entire family is one of the following five, none of which is an improvement claim:

- (a) `Kalmar.tex` line 262: "its induced transcendental map gives ρ(S) = ρ(J_S)" — the map on transcendental lattices induced by a graph closure; standard Hodge-theory usage.
- (b) `Kalmar.tex` lines 403–406 (sigmoid-fold subsection): "Hermite–Lindemann and the displayed equations imply x, w, γ are all transcendental at the folds (paper-level)" — a transcendence assertion about a separate analytic benchmark, and the same paragraph states explicitly that this residual is NOT identified with "a Kalmár convolution identity, toric de Rham divergence or a Fermat cycle".
- (c) `docs/KALMAR_DIVISOR_BRIDGE_GATE.md` line 76 and `docs/KALMAR_COMPACT_PICARD_FUCHS_ORDER20.md` line 139: "transcendental" in the lattice/period sense ("matching transcendental…", "not identify its transcendental periods with the full Fermat…").
- (d) `src/kalmar_gradient_surface_certificate.py` line 106: a function named `transcendental_control()` — a nonalgebraic control case in a gradient-surface certificate.
- (e) `src/imported/rationalhodge/glove/kalmar_totient_path_finder.py` lines 4 and 60: comments about mapping "a target transcendental (e.g., SymmetryBreakerSigmoidNet's z_break)" — a neural-network target value, the same sigmoid material as (b).

If the improvement Patrick described exists, it is not written down in anything the family has in this tree.

### Item 7 — "Kalmar combinatorics" (Patrick's term): **PARTIALLY answered (referent defined by content; the phrase itself never defined)**

- The phrase "Kalmar combinatorics" is defined nowhere in the family. The family's own names for its subject are "Weighted Kalmár arithmetic" (`Kalmar.tex` section title), the "signed Kalmár totient recurrence" (draft headers), the "Kalmár prime-grid" (draft namespaces `WST.Hodge.KalmarPrimeGrid`), and the "signed Kalmár boundary" (`HodgeKalmarBoundaryConvolution.lean` header).
- If Patrick's phrase refers to this in-tree family — which only he can confirm — then its combinatorics is exactly the content of §1: the totient recurrence K_z, its closed form ∏_{p | n} (1 − p) at z = −1, the prime grid c_{ij}(z), and the boundary factors 1 and 1 − p. The family contains no second, separate combinatorial system the phrase could denote.

## 3. Nested radicals specifically: **ABSENT as a construction**

The formula's defining shape — a root whose index and radicand are both members of one indexed family — occurs nowhere in the family. Every radical in the searched scope is one of:

- Square roots defining double covers: S : w² = F (`Kalmar.tex` line ~44) and the fiber equation w² = F(y) — index 2, radicand a polynomial.
- The period integrand power Q^{−1/2} / (1 − tP/M)^{−1/2} (`Kalmar.tex` lines ~57–66).
- Computational square roots: `mp.sqrt(...)` in period and graft codes (`src/kalmar_elliptic_graft_control.py`, `src/kalmar_elliptic_period_enclosure.py`, the `kalmar_pf_jacobian_selftest` files), `math.isqrt` for divisor enumeration (`src/kalmar_k3_toric_period.py` line 9), and a Cardano-style `mp.sqrt(radical)` of a cubic in `src/imported/rationalhodge/kalmar_matched_cycle_check.py` lines 91–92 (the variable is named `radical`; it is a square root of a cubic expression, taken numerically).
- "radical membership exponents" in `src/kalmar_rdp_reduction_bounds.py` line 49 — ideal radicals in a Gröbner-basis chart check, not root extraction.

The strings "nested" (outside "nested radical" in the intake record itself), "nthroot", and "th root" have zero hits in the family. There is no root of index greater than 2, and no root of a family member, anywhere in the material.

## 4. Do the family's conventions settle the transcription ambiguities? **No**

The intake flagged two glyph questions: P_{X7} vs P_{Xγ} ("7" vs Greek gamma), and Greek vs Latin index letters (α, β). The family cannot settle either: its indices are the Latin letters i, j (grid exponents), p, q (primes), z (twist), n (argument), and it contains no subscripted member whose letterforms could be compared. (γ does occur in the family — as a Hodge-character list in `FermatKalmarRemainderAllDim.lean` and as the sigmoid parameter in `Kalmar.tex` — in neither case as an index of a P-family, so it neither supports nor excludes the γ reading.) Both ambiguities remain the authors' to resolve.

## 5. Summary for relay — what the in-tree material already answers, and what only Patrick can supply

**Already answered by his own in-tree material:**

- What "Kalmar" refers to on our side: the weighted Kalmár arithmetic — the totient recurrence K_z with K_{−1}(n) = ∏_{p | n} (1 − p), its prime grid c_{ij}(z) = K_z(p^i q^j) over distinct coprime primes, and the signed boundary factors (item 7, §1).
- That the family's primes are pairs of distinct coprime primes and its grid data are the boundary values 1 and 1 − p (item 2).
- That the family does contain partial-derivative identities — for a period, with respect to polynomial coefficient variables (item 5) — and three defined uses of the letter N (item 3).

**Only the authors can supply (nothing in the tree answers these):**

- The definition of the P_X family and the meaning of the subscripts Xα, Xβ, X7/Xγ, X0 (item 1 — ABSENT in-tree).
- Whether the root indices and radicands are prime, and what "modular" constrains (item 2, second half).
- Which N the formula's denominator is (item 3).
- What ω is and which variable tends to it (item 4 — ABSENT in-tree; the family's only ω is a differential form).
- What the ∂-quotient means (item 5, second half).
- The statement of the transcendence improvement — the quantity, the previous bound, and the improved bound (item 6 — ABSENT in-tree; the family's only transcendence assertion is the sigmoid-fold one, which its own text separates from the Kalmár identities).
- Confirmation that "Kalmar combinatorics" denotes this in-tree family at all (item 7).

**Net position:** the nested-radical formula and the transcendence claim remain a LEAD whose definitions are not in our tree. The Kalmar family in-tree is a different, well-defined body of arithmetic (totient recurrence + prime grid + K3 period certificates) that shares the name and the prime-grid flavour, and nothing in it defines the formula's symbols.
