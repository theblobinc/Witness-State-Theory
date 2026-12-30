# WCAS Tier-S signatures — L2S / OMA wp-hodge corpus (2026-12-30)

Collection: **L2S corpus** (see `wcas-crosslab-20261230-l2s-collection.md`).
Source: github.com/lefttosolve2/open-math-agents @ main HEAD
`5a5887fc46e7df78fc997c898e0e174e1ba30b28`, Apache-2.0.
Staged copy: `labs/wst-arithmetic-synthesis-lab/l2s-corpus/oma-open-math-agents/`.
Mirror of record: `labs/wst-hodge-lab/upstream/open-math-agents/`.
Census: `labs/wst-arithmetic-synthesis-lab/recursive-state/l2s-census/`
(426 Lean files, 210,146 declarations, 6,450 import edges, 464 `def H<k>` hypotheses;
exactly one sorry in the corpus — the by-design sorry in the statement's `main`).

**Every signature below is a LEAD.** Nothing in this note is a verified transport.
Signatures were extracted from the staged files themselves (statement + the three
root reductions read in full, 2026-12-30).

---

## SIG-OMA-WP-HODGE-STATEMENT — the wp-hodge statement (homological form)

File: `statements/wp-hodge-conjecture.lean`, namespace `OMA.S_wp_hodge_conjecture`.
Credit header in file: **@Hennyrick**; statement source Wikipedia (Hodge conjecture);
file cites Deligne, *The Hodge Conjecture*, pp. 45–46, and Ginzburg,
arXiv:math/9802004, Prop. 1.1.

- **Ambient typing:** `HSpace n := (Fin (n+1) × Fin (n+1)) → ℂ`. A projective point
  is a Hermitian rank-1 projector: `projPt z = fun ij => z i * conj (z j) / Σ_j z j * conj (z j)`.
- **Algebraic sets:** `ProjAlg n X` — X is the projPt-image of the common zero locus
  of a set of homogeneous `MvPolynomial (Fin (n+1)) ℂ`.
- **Smoothness:** `SmoothProj n d X` — ProjAlg + connected + holomorphic chart lifts
  into ℂ^d with injective real Fréchet derivative and continuous local inverse.
- **Dimension bound (typed):** `SmallSupport n k Y` — ProjAlg Y plus k+1 hyperplanes
  with no common point on Y (projective dimension theorem form of dim Y ≤ k).
- **Chains:** `Chain k E := Simplex k E →₀ ℚ` — finitely supported ℚ-chains of
  continuous simplices; `boundary` is the explicit alternating face sum over ℚ;
  `IsCycle c` is the typed vanishing `boundary c = 0` (exact, over ℚ).
- **Periods:** `period ω c = Σ_s q_s · ∫_{stdSimplex} ω` along smooth simplex
  extensions — ℚ-linear in c, ℂ-valued.
- **Typed-zero behaviour (the hypothesis):** c is a smooth rational 2k-cycle in X
  whose period functional vanishes **exactly on the off-diagonal pure-type sector**:
  for every smooth ambient form ω of degree 2k with `OffDiagonalTest X d k ω`
  (pure type (a,b), a + b = 2k, **a ≠ b**, closed on tangent vectors), `period ω c = 0`.
  This is a *typed* vanishing — period-zero against the off-diagonal sector only,
  not against all forms. The file header states the design explicitly: "No choice
  of cohomology theory or cycle-class map occurs in the hypotheses."
- **Conclusion:** ∃ Y ⊆ X with `SmallSupport n k Y`, a cycle a supported in Y, and a
  chain b in X with `boundary b = c − a` — c is homologous **inside X** to a
  small-support cycle.
- **Bijection data:** none asserted. The statement is an implication
  (period-vanishing class) → (small-support homology class), not a bijection.
- **Status of `main`:** SORRY-BOUND — proved by `sorry` in the statement file by
  design; the registry's reductions/proofs are what carry content.

## SIG-OMA-R1 — root reduction R1 (case split by k)

File: `reductions/wp-hodge-conjecture.R1.lean` (credit per the Dec 30, 2026
lefttosolve investigation: AnilAlapati). `main : H1 → H2 → H3 → statement`, by an
exhaustive case split on k (k = 0 and k = d are discharged by internal lemmas
`hodge_zero` / `hodge_top`).

- **H1:** the statement at k = d − 1, d ≥ 2 — the divisor / Lefschetz-(1,1) case. **CLOSED** (proof in main).
- **H2:** the statement at k = 1, d ≥ 3 — 1-cycles. **CLOSED**.
- **H3:** the statement for 2 ≤ k, k + 2 ≤ d — **the open core**. **OPEN.**

## SIG-OMA-R2 — root reduction R2 (support-dimension descent)

File: `reductions/wp-hodge-conjecture.R2.lean`. `main` by induction over
support-dimension steps.

- **H1:** one-step descent — a representative supported in dimension ≤ k+1 yields
  one supported in dimension ≤ k, same homology class in X. **CLOSED**.
- **H2:** low-degree base case, 1 ≤ k, 2k < d. **CLOSED**.
- **H3:** parametrized middle step — support dim j+1 → j for k+1 ≤ j, j+1 ≤ d,
  j+1 ≤ 2k, with the period-vanishing hypothesis. **OPEN** (the R2 form of the core).

## SIG-OMA-R3 — root reduction R3 (projection + period duality)

File: `reductions/wp-hodge-conjecture.R3.lean`. `main` by a submodule/quotient
argument over the ℚ-module of chains.

- **H1:** generic-projection input — from `SmallSupport n k Y`, a single nonzero
  polynomial in the hyperplane coefficients detects the dimension bound
  (common-projection step). **CLOSED** (direct proof in main).
- **H2:** period duality — every ℚ-linear functional φ on 2k-simplices that
  vanishes on simplex boundaries and on every small-support cycle in X factors as
  a finite ℚ-linear combination of periods of off-diagonal test forms
  (∃ finitely many ω_j with `OffDiagonalTest`, and ℚ-linear maps f_j : ℂ →ₗ[ℚ] ℚ,
  with φ(c) = Σ_j f_j (period (ω_j) c)). **OPEN** (the R3 form of the core).

## The three open cores — one signature, three encodings

SIG-OMA-CORE (R1.H3 / R2.H3 / R3.H2): each is the full-strength statement with the
classical cases stripped out — domain all connected smooth projective X of
dimension d ≥ 4, cycles of degree 2k with 2 ≤ k ≤ d − 2, hypothesis the
off-diagonal period vanishing, conclusion small-support homology. Registry-wide
the tree has 96 untouched frontier leaves under these three cores; no frontier
leaf has a counterpart in our tree. "One leaf from closed" on the cheapest chains
(R1 and R3) means one leaf of this formal tree — a fully general
analytic-geometry statement, not a computation.

---

## Matching against live WCAS / Hodge blanks (all verdicts LEAD-level)

- **Q4 (Chow-to-Betti correspondence) — PARTIAL MATCH, mismatch is the point.**
  The OMA shell is homological by design and contains **no cycle-class map and no
  Betti cohomology group at all**. `SmallSupport` homology is a chain-level
  surrogate for the conclusion, not the Chow→Betti correspondence. The mismatch
  set is exactly {cycle-class map, Betti target} = Q4 itself. OMA supplies no
  Q4 material.
- **Q5 (residue-cohomology) — NO MATCH.** No residue data, no residue map, no
  cohomology of any kind occurs in the OMA statement or root reductions.
- **Q6 (geometric spanning) — PARTIAL MATCH (shape only).** The conclusion shape
  (homologous to a cycle supported on a ≤ k-dimensional algebraic set) matches
  the spanning obligation's shape, but in OMA that conclusion is *assumed as the
  core hypotheses* H3/H2 — the geometric content is precisely what is open.
  No transport.
- **Q7 (Lean purity) — NO TRANSPORT.** OMA modules live in their own namespaces
  (`OMA.S_wp_hodge_conjecture`, `OMAReductions.*`) against the registry's own
  statement shell; the root is SORRY-BOUND. None of our qualified modules imports
  them, and their qualification status in the registry is the registry's checker,
  not our fleet axiom audit.
- **Q8 (rational descent) — PARTIAL MATCH (typing only).** OMA is ℚ-typed
  throughout (`Chain = →₀ ℚ`), so descent is built into the shell's typing rather
  than proved as a theorem. Signature-compatible; no descent result to transport.
- **B-HODGE-MOD3-REPLAY — NO MATCH.** The OMA shell is characteristic-0,
  complex-analytic; no mod-3 or finite-field data occurs.
- **HODGE-DUAL-JACOBIAN (Q12, SETTLED by our dual route) — SIGNATURE RELATION,
  NOT A MATCH.** R3.H2 is a period-duality statement: functionals on cycles
  factored through periods. That is the same duality *motif* as our settled
  socle-functional computation λ on the Fermat sextic (Q(P,P) = 16, two exact
  certificates) — but R3.H2 quantifies over the full cycle space of a general X,
  while Q12 is a finite-dimensional pairing on one variety. Neither discharges
  the other; recorded as a motif relation for the atlas.
- **HODGE-* liaison / peeler avenues — NO MATCH.** No liaison, lattice, or
  discriminant data occurs in the OMA shell.

**Net:** the OMA signatures match our open obligations at the statement-shape
level only. The mismatch set {Q4 cycle-class correspondence, Q5 residue data,
Q6 geometric spanning content} is exactly the geometric layer the OMA
formalization encodes as hypotheses. The corpus's value to WCAS is the complete,
sorry-audited reduction tree (which steps are closed, which are the core) — not
a discharge of any Hodge-lab obligation.
