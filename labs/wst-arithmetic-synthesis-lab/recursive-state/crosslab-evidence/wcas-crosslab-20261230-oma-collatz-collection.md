# WCAS collection registration — OMA Collatz (2026-12-30)

Hugh's direction (Dec 30, 2026, 4:26 PM): the Collatz material in
lefttosolve2/open-math-agents is to be pulled into our project and
ingested into WCAS as well. This note registers **OMA Collatz** as a
WCAS collection, sibling to the L2S corpus registration of the same day
(`wcas-crosslab-20261230-l2s-collection.md`). All claims below are LEADs
unless a receipt is cited; nothing here promotes a lab claim.

## Sources and provenance

- **OMA Collatz corpus:** github.com/lefttosolve2/open-math-agents @
  HEAD `41854acd006d295af8fad6110197b422e7b6da6d`, Apache-2.0 (LICENSE +
  NOTICE staged with the files; per-file `Credit:` headers preserved).
  Mirror of record: `labs/wst-collatz-lab/upstream/open-math-agents-collatz/`
  (manifest `labs/wst-collatz-lab/upstream/open-math-agents-collatz-MANIFEST.json`;
  tar sha256 `9578eefe7bca65bb3bd25d157f16eaaf7c49a7c93b1f2e36df140f19430dfade`).
  Full provenance/status record:
  `labs/wst-collatz-lab/docs/UPSTREAM-IMPORT-20261230-OMA-COLLATZ.md`.
- Inventory (mechanical closure over the registry listings): six
  Collatz-scope problems; 728 files staged (statements 4, reductions
  441, proofs 281, LICENSE, NOTICE), 13,531,881 B.

## Staging (ingest boundary respected — ingest_cycle.py never run, no store lock touched)

- `labs/wst-arithmetic-synthesis-lab/l2s-corpus/oma-collatz/` — the
  complete corpus, 728 files, re-hashed on staging: 0 mismatches.
  Cross-collection dedupe by sha256: exactly one duplicate — LICENSE,
  byte-identical to `l2s-corpus/oma-open-math-agents/LICENSE` (staged
  anyway so the collection is self-contained; recorded here, not hidden).
- The standing ingest cycle scans every `labs/wst-*` tree for
  `.md/.txt/.tex/.lean/.rst` files ≤ 3 MB: all 728 files are ≤ 511,893 B,
  so the corpus is ingest-visible both from this staging area and from
  its Collatz-lab mirror.

## Typed signatures (per the WCAS METHOD; all LEADs)

- **SIG-OMA-A006577** — `a : ℕ → ℤ`, stopping time of the unaccelerated
  map with a *typed failure value*: `a n = −1` iff 1 is never reached.
  The `−1` is a distinct non-termination state, not a count — the
  closest OMA object to a witness-typed terminal classification.
  PARTIAL MATCH to the Collatz lab's Terminal/Unresolved typing.
  MISMATCHES: unaccelerated map; no witness word, no margins retained.
- **SIG-OMA-CC-R1** — the classical pair (boundedness, cycle exclusion)
  as the root decomposition of `CollatzConjecture`. MATCHES the logical
  shape of the programme's P1-divergence / P2-cycle split. MISMATCH:
  purely propositional — no D, P, N quantities, no typed witnesses.
  Both halves OPEN upstream.
- **SIG-OMA-CC-R2H2** — crossing-ratio predicate: on the 8 surviving
  residue classes mod 96, `n ≥ 1000` has a prefix with
  `3001^o < 2^e · 1000^o`. PARTIAL MATCH to P1's crossing-existence
  signature `2^{A_k} > 3^k`. MISMATCHES: weakened margin (3.001 vs 3),
  scale (10^3 vs 9×10^10), class set mod 96 (vs 2^A), no attainment
  (envelope) question. Status upstream: OPEN leaf.
- **SIG-OMA-FOUR-BLOCK** — parity-block signature: shortcut map,
  `W = {11110, 11101, 11011, 10111} ⊂ {0,1}^5`, block multiplier
  `81/32 > 1`; the statement is "no start keeps every aligned 5-block
  in W". MATCHES the Collatz lab's periodic-block exclusion signature
  (directive §7: indefinitely expanding block orbits are excluded).
  MISMATCHES: one-step shortcut map vs fully accelerated map; aligned
  blocks (multiples of 5) only. **Candidate transport (LEAD): the lab's
  block theorem implies this statement modulo a formalization bridge.**
  Upstream status: untouched (no reductions, no proofs).

## Named matching targets (Hugh, Dec 30, 2026, 4:28 PM) — per-item verdicts

1. **The 8 terminal-minimum windows** — n=703 (k=41, t≤225; k=82, t≤197;
   k=94, t≤1339), n=1055 (k=41, t≤41; k=82, t≤17; k=94, t≤1132),
   n=1407 (k=94, t≤941), n=2111 (k=94, t≤574): **NO HIT.** No OMA leaf
   states a minimal-depth-failure window or endpoint bound; the
   numerals appear only as finite-table data ((703, 11) in a
   stopping-time table; 1055 in a survivor list).
2. **Envelope attainment at k ∈ {240, 254}** (P1 wide targets,
   unattained through ~90.3 billion): **NO HIT.** No word-length or
   envelope statement at large k anywhere in the corpus; `240`/`254`
   occurrences are analytic constants / table-tuple components.
3. **Descent at first crossing; candidate bound N ≥ D−P; 64 | N at
   k≥2** (P2 core): **NO HIT as stated.** Nearest relative is
   SIG-OMA-CC-R2H2 above — crossing existence, not descent at crossing;
   open upstream.
4. **B-COLLATZ-MERSENNE-DROP** (Mersenne-start first-drop times):
   **NO HIT** — no Mersenne-specific material in the corpus.

## Per-problem status (for the WCAS frontier cross-check)

- `CollatzConjecture.collatz_conjecture` (statement external, in
  FormalConjectures): 841 nodes, 213 closed, 315 frontier leaves, root
  OPEN. Cheapest frontier: root-reduction hypotheses (density R3/R4/R6,
  `fam`-coalescence R7–R12, per-class `decide` R5); the mathematical
  core is R1.H1 (boundedness) / R1.H2 (no nontrivial cycles).
- `oeis-a006577`: 31 nodes, 7 closed (the finite `n < 1000` check and
  six fragments of the `[10^4, 2^68)` branch), 14 frontier, root OPEN.
- `Arxiv.2107.12475.CollatzLike`: the Erdős ternary-digit conjecture —
  NOT a Collatz-dynamics statement (name collision only); 164 nodes,
  66 closed, root OPEN (16 residue classes mod 162 survive).
- Untouched statements: `collatz-four-block-escape` (see
  SIG-OMA-FOUR-BLOCK — the actionable one), `cantor-dust-…` (a
  (5n+b)/4-type variant map), `bb6-collatz-like` (BB6 holdout TM).

## Suggested WCAS pickup

- Register **OMA Collatz** as a collection with the four signatures
  above; cross-check new Collatz-lab receipts against target items
  1–3 (any future change to a NO HIT is material).
- The four-block transport is a candidate synthesis task: statement
  file staged at
  `l2s-corpus/oma-collatz/statements/collatz-four-block-escape.lean`.
