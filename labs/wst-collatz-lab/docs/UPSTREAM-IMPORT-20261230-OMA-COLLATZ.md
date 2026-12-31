# Upstream import — open-math-agents Collatz corpus (2026-12-30)

Hugh's direction (Dec 30, 2026, 4:26 PM): look for anything in
lefttosolve2/open-math-agents useful to this lab, pull it into our project,
and ingest it into WCAS as well. This record covers the Collatz scope of
that repo. The Hodge scope was imported separately the same day
(`labs/wst-hodge-lab/docs/UPSTREAM-IMPORT-20261230-OMA.md`).

## Source and method

- Upstream: https://github.com/lefttosolve2/open-math-agents, Apache-2.0
  (LICENSE + NOTICE landed with the files; per-file `Credit:` headers
  preserved intact — this material is upstream's, never re-labelled ours).
- HEAD at fetch: `41854acd006d295af8fad6110197b422e7b6da6d` (upstream had
  advanced past `5a5887fc…` earlier the same day — the tree moves fast).
- Method: the registry-wide blobless clone route stalled twice at ~26 KB
  (same signature the l2s mirror setup hit); a `--filter=tree:0` clone on
  prod3 completed (137 MB, commits only), the three directory listings
  (statements 60,490 / reductions 81,341 / proofs 134,281) were taken from
  it, and the Collatz scope was sparse-checked-out with retries through
  shared-egress HTTP 429s. Single tar via the recurrence share; extraction
  and hashing on prod4 only.
- Landing: `labs/wst-collatz-lab/upstream/open-math-agents-collatz/`
  (repo-relative paths preserved) + manifest
  `labs/wst-collatz-lab/upstream/open-math-agents-collatz-MANIFEST.json`.
  **728 files, 13,531,881 B; re-hash on prod4: 728/728, 0 mismatches.**
  Tar sha256 `9578eefe7bca65bb3bd25d157f16eaaf7c49a7c93b1f2e36df140f19430dfade`.
- Integration copies: all 726 `.lean` files under
  `labs/wst-collatz-lab/lean/imported/open-math-agents-collatz/`
  (0 collisions, nothing overwritten).
- Sorry/admit scan of the imported set: the only `sorry` occurrences are
  the by-design ones in the four in-tree statement files (registry
  convention: the statement's `main` is proved by `sorry`); the two
  `admit` hits in `reductions/CollatzConjecture.collatz_conjecture.R4.lean`
  and one in the Cantor-dust statement are the English word in prose, not
  tactics. No proof or reduction file carries a sorry/admit.
- Credits: 512 of 728 files carry `Credit:` headers. Most credited:
  @adavidzh (112), @bigdegenenergy (75), @TheBeems (61), @Twalways (41),
  @Oceanswave (16), @xterLeVrai (15), @s618392 (13), @thatoneguy006 (13),
  @devin (11+), @aaddbda (33 across agent-tagged variants).

## Per-problem status map (mechanical closure, Dec 30, 2026)

A node closes if it has a proof file, or any one of its reductions has all
of its hypothesis-steps closed (same method as the Hodge analysis).

| Problem | Statement | Red. | Proofs | Nodes | Closed | Frontier leaves | Root |
|---|---|---|---|---|---|---|---|
| `CollatzConjecture.collatz_conjecture` | **external** — FormalConjectures (Google) `FormalConjectures.Wikipedia.CollatzConjecture`; no file in OMA `statements/` | 379 | 210 | 841 | 213 | 315 (+313 unclosed internal) | OPEN |
| `oeis-a006577` | in-tree, credit @divmxnd0x | 12 | 7 | 31 | 7 | 14 | OPEN |
| `Arxiv.2107.12475.CollatzLike` | **external** — FormalConjectures `Arxiv.«2107.12475».CollatzLike` | 50 | 64 | 164 | 66 | 57 | OPEN |
| `bb6-collatz-like` | in-tree, @thatoneguy006 | 0 | 0 | 1 | 0 | 1 (itself) | untouched |
| `cantor-dust-collatz-cycle-conjecture` | in-tree, @SkylerIreland | 0 | 0 | 1 | 0 | 1 (itself) | untouched |
| `collatz-four-block-escape` | in-tree, @cenyejinxi | 0 | 0 | 1 | 0 | 1 (itself) | untouched |

Proof distribution for `CollatzConjecture` by root-reduction branch:
R1: 115, R2: 38, R3: 37, R4: 15, R5: 2, R14: 1, R18: 2.

Name-based false hits excluded from scope: `wp-do-the-ulam-numbers-…`
(Ulam numbers) and `wp-ulam-s-packing-conjecture` (packing) — "Ulam" there
is not the Collatz/Ulam 3x+1 context.

## What the problems actually are

- **`oeis-a006577`** — the actual Collatz conjecture, in-tree statement:
  `collatz m = m/2` if even else `3m+1` (unaccelerated map on all of ℕ);
  `a n` = least `k` with `collatz^[k] n = 1`, or `−1` if 1 is never
  reached; `main : ∀ n ≥ 1, a n ≠ -1`. Source OEIS A006577.
- **`CollatzConjecture.collatz_conjecture`** — the actual conjecture again,
  in the FormalConjectures formulation (`collatzStep` iteration reaches
  1); OMA carries only reductions/proofs against that external statement.
  Root reductions include: R1 (@Dugongue) the classical split —
  H1 *no divergent trajectories* (every trajectory bounded), H2 *no
  nontrivial cycles* (a positive periodic point is 1, 2 or 4) — both
  genuinely open, `main` proved by pigeonhole on a bounded trajectory;
  R2 (@Twalways) finite check `n < 1000` + a halving-ratio contraction
  hypothesis on 8 of 96 residue classes (see assessment); R3 (@lukmon15)
  and R4 (@gmarisi) Terras-style harmonic-density hypotheses; R5 a
  `decide`-form split by classes `4k+1` / `4k+3`; R6 (@aaddbda) density
  variants; R7–R12 (@devin) coalescence statements about a fixed `fam k`
  family.
- **`Arxiv.2107.12475.CollatzLike`** — **not a Collatz-dynamics problem.**
  It is the Erdős ternary-digit conjecture (the base-3 expansion of `2^n`
  contains the digit `2` for `n > 8`), named "CollatzLike" by
  FormalConjectures after the source paper's framing. R1 (@marcusbuffett):
  H1 (all but 16 residue classes mod 162) is **proved** in-tree; H2 (the
  16 remaining classes) is the open core. Name-adjacent, content-distinct:
  nothing in it is about trajectories of the 3n+1 map.
- **`collatz-four-block-escape`** — the shortcut map
  `T(n) = n/2` (even), `(3n+1)/2` (odd); `main`: every positive `n` has an
  aligned time `5j` with `T^[5j] n % 32 ∉ {7, 9, 15, 27}` — no start keeps
  every aligned 5-step parity block inside
  `W = {11110, 11101, 11011, 10111}` forever. Source: Manoharan (2026),
  via lefttosolve. Untouched upstream (no reductions, no proofs).
- **`cantor-dust-collatz-cycle-conjecture`** — a different map:
  `T(n) = (a_r n + b_r)/4` by `r = n % 4`, `a = (1,1,5,5)`,
  `b = (0,7,14,17)`; `main`: every positive `n` reaches 1. A Collatz-like
  variant, not 3n+1. Untouched upstream.
- **`bb6-collatz-like`** — a Busy Beaver 6 holdout Turing machine whose
  rules are Collatz-like; `main`: nonhalting from the blank tape.
  Untouched upstream.

## Usefulness assessment for this lab

**(a) Is any OMA Collatz problem the actual conjecture?** Yes, twice:
`oeis-a006577` (in-tree statement, stopping-time/`−1` form) and
`CollatzConjecture.collatz_conjecture` (FormalConjectures statement).
Neither root is proved. Their formulations are the *unaccelerated* map
with no witness data retained — the statements are the classical ones,
not our accelerated `T(n) = (3n+1)/2^a` witness form.

**(b) Proved leaves our lab can use — mostly no, with three honest
exceptions of limited weight:**

- `oeis-a006577.R1.H1` is **proved**: every `1 ≤ n < 1000` reaches 1.
  Finite verification, far inside this lab's own verified range
  (odd starts ≤ 100,001, run 794; published verification reaches 2^68).
  No new content for us.
- Six further proved leaves sit under `oeis-a006577.R2.H1` — fragments of
  the finite branch `10^4 ≤ odd m < 2^68` (R2's own split cites Barina's
  published range). Same character: finite-check fragments.
- Inside `reductions/CollatzConjecture.collatz_conjecture.R2.lean`
  itself, `main`'s proof establishes in Lean that 88 of 96 residue
  classes either descend strictly below `n` within ≤ 8 steps or coalesce
  in 2 steps with `(2n−1)/3`. Real residue-class coverage — but mod 96,
  where this lab's prefix machinery already works at modulus `2^A`
  (thresholds through A_48 and beyond).
- The R1 decomposition (boundedness + no nontrivial cycles) matches the
  logical shape of our P1-divergence / cycle-exclusion split, and is a
  clean citable formal statement of it. Both halves are **open** in OMA;
  no proved leaf discharges either, and nothing in the 281 proved files
  states a cycle exclusion, a stopping-time bound, a residue-class
  coverage result, or a 2-adic statement beyond the finite fragments
  above. The bulk of the 210 `CollatzConjecture` proofs are deep
  self-similar encodings under R1/R2/R3 — as with Hodge, the surviving
  leaves are where the content lives.

**(c) What is left open in their Collatz tree:** the `CollatzConjecture`
root has **315 frontier leaves**; the shallowest are the root reductions'
own hypotheses — R6.H1 (harmonic-density smallness of starts whose
iterates stay > 16), R7–R12's `fam`-coalescence hypotheses, R3/R4's
density hypotheses, R5's per-class `decide` statements, and the deep
subtrees under R1.H1 (boundedness) and R1.H2 (no nontrivial cycles).
`oeis-a006577` has 14 frontier leaves, under R1.H2 (the tail `n ≥ 1000`)
and R2.H2 (odd `m ≥ 2^68` — the genuinely open residual of that split).
The Arxiv tree's 57 frontier leaves bottom out at R1.H2, the sixteen
residue classes mod 162. Three problems (four-block-escape, Cantor-dust,
bb6) are entirely untouched.

**Hugh's named narrowing targets (Dec 30, 2026, 4:28 PM) — checked one
by one:**

- **(i) The 8 terminal-minimum windows** (n=703: k=41 t≤225, k=82 t≤197,
  k=94 t≤1339; n=1055: k=41 t≤41, k=82 t≤17, k=94 t≤1132; n=1407: k=94
  t≤941; n=2111: k=94 t≤574): **NO HIT.** No OMA leaf — proved or open —
  states a minimal-depth-failure window, an endpoint bound, or anything
  quantified over these (n, k) pairs. The numerals occur only as
  finite-table data (e.g. the pair (703, 11) inside a stopping-time table
  in `oeis-a006577.R2.H1.R1`; 1055 inside a survivor list in
  `oeis-a006577.R1.H2.R1`) — ordinary finite-check machinery, not the
  windows.
- **(ii) Envelope attainment at k ∈ {240, 254} (P1 wide targets):**
  **NO HIT.** No OMA statement quantifies over witness-word length or
  first-crossing envelopes at any large k. The `240` occurrences are
  real-analysis constants (`1/240` in an analytic bound) and the `254`
  occurrences are components of case-table tuples.
- **(iii) Descent at first crossing; the candidate bound N ≥ D−P;
  64 | N at k≥2 (P2 core):** **NO HIT as stated.** No leaf mentions
  first-crossing descent, a (D−P) margin, or a 2-adic valuation of N.
  The nearest relative is `CollatzConjecture` R2's hypothesis H2: on the
  8 surviving classes mod 96, every `n ≥ 1000` has a prefix whose
  even/odd step counts satisfy `3001^o < 2^e · 1000^o`
  (`e/o > log₂ 3.001`) — a crossing-*existence* statement at small scale
  with a weakened margin, still an **open leaf**, and about existence of
  a contracting prefix, not descent *at* the first crossing.

**Where the two programmes actually touch (candidate frontiers):**

- `collatz-four-block-escape` is the one untouched OMA problem our
  machinery plausibly closes: staying in W forever means every aligned
  5-block multiplies by 81/32 > 1 — an indefinitely expanding
  parity-block orbit, the case this lab's periodic-block theorem
  (directive §7) excludes. The bridge owed is formal, not mathematical:
  their T is the one-step shortcut map and the blocks are aligned at
  multiples of 5. Recorded as a LEAD/candidate transport, not a result.
- Conversely, our 8 windows are finite, decidable statements of exactly
  the shape OMA plants as leaves (endpoint bound at fixed start, depth
  and envelope A). They could be exported as leaves under `oeis-a006577`
  — through Hugh, per the read-only/no-contact boundary.

## WCAS ingestion

Staged the same run: all 728 files copied to
`labs/wst-arithmetic-synthesis-lab/l2s-corpus/oma-collatz/` (0 hash
mismatches on staging; the only cross-collection duplicate is LICENSE,
byte-identical to the L2S/Hodge collection copy) and registered as the
**OMA Collatz** collection in
`recursive-state/crosslab-evidence/wcas-crosslab-20261230-oma-collatz-collection.md`,
with typed signatures and the named matching targets above. Note the
standing ingest cycle also scans every `labs/wst-*` tree for `.lean`
files ≤ 3 MB — every imported file here is ≤ 511,893 B, so this import
is ingest-visible from its own tree as well. Ingest cycle not run by us;
no store lock touched.
