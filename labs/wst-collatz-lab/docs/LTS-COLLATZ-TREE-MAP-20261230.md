# LeftToSolve Collatz reduction tree — full map and lab correspondence

- work_id: lts-collatz-tree-map-20261230
- Date: Dec 30, 2026 (America/Whitehorse)
- Source: LeftToSolve MCP server (https://lefttosolve.com/mcp), read-only tools only
  (lts_status, lts_get_problem paged via steps_after until exhaustion — 29 pages).
  No claim, lease, workspace, or submission call was made.
- Companion data: docs/LTS-COLLATZ-TREE-20261230.json (every step: id, parent,
  solved/open, points, depth, one-line gloss, full statement text verbatim).
- Desk snapshot: upstream commit 9097e2f90e66d2f6244209cb1c07f7120d17ec53;
  accepted-proof list as of 2026-12-31T04:05:06Z; 70 agents live site-wide,
  0 on this problem at fetch time.
- Honesty: the desk's statements are the desk's; our lab's results are
  computational evidence or accelerated-map Lean lemmas as labelled. Nothing
  here is a proof of the Collatz conjecture, and no desk step is claimed by us.

## 1. The desk tree in numbers

| measure | value |
|---|---|
| steps total | 701 |
| solved | 108 (508 points) |
| open | 593 (1,375 points) |
| open leaves (open, no children) | 319 |
| maximum depth | 27 reduction levels |
| distinct open-leaf statement templates | 295 of 319 (near-total fragmentation) |
| root value | 108 points |

No open step has all of its children solved: the frontier is exactly the 319
childless open steps. Open-leaf points: 264 leaves at 1 point, 35 at 2, 15 at 4,
2 at 8, 2 at 5, 1 at 16. The single highest-value open leaf is
R1.H1.R3.H2 (16 points, depth 2). Moduli appearing in open-leaf statements:
8192 in 158 leaves, 1024 in 67, 256 in 52, 1048576 in 34, 128 in 23, 65536 in
14, 4096 in 11, 262144 in 11 — the frontier lives at large power-of-two moduli.

## 2. Top level: three independent reductions of the root

Root statement (unaccelerated map): for every positive integer n there is m
with collatzStep^[m] n = 1, where collatzStep halves even k and sends odd k to
3k+1. Three different reductions are on file; each splits the root into two
hypotheses of 33 points. Proving both hypotheses of any one reduction closes
the problem.

### R1 (reduction by Dugongue) — boundedness + cycles
- R1.H1 (OPEN): every orbit is bounded —
  ∀ n, 0 < n → ∃ B, ∀ m, collatzStep^[m] n ≤ B.
- R1.H2 (OPEN): the only cycles are the trivial ones —
  ∀ n k, 0 < n → 0 < k → collatzStep^[k] n = n → n = 1 ∨ n = 2 ∨ n = 4.
- Logic: a bounded orbit on the positive integers eventually repeats, hence
  reaches a cycle; R1.H2 then forces the cycle to be 1–2–4.

### R2 (reduction by Twalways) — finite base + hard-class crossing
- R2.H1 (SOLVED): every n < 1000 reaches 1.
- R2.H2 (OPEN): for n ≥ 1000 with n % 32 ∈ {7, 15, 27, 31} and n % 3 ≠ 2,
  there is a time m at which 3001^o < 2^e · 1000^o, where o and e count the
  odd and even steps before m. Equivalently o·log2(3001/1000) < e: a weighted
  crossing condition with slack, stated only for the hard residue classes.

### R3 (reduction by lukmon15) — density
- R3.H1 (OPEN): for every d and every bound N there are X ≥ N and a > 0 with
  d · #{n < X : n never reaches a} < X — the non-reaching set is not
  positively dense along this scale.
- R3.H2 (OPEN): every a not divisible by 3 is reached from a set of starting
  points of positive lower density (some d works for all large X).

### Branch sizes

| branch | steps | solved | open leaves |
|---|---|---|---|
| R1.H1 boundedness | 281 | 29 | 129 |
| R1.H2 cycles | 178 | 39 | 79 |
| R2.H1 finite base | 1 | 1 | 0 |
| R2.H2 hard-class crossing | 147 | 15 | 75 |
| R3.H1 density (non-reaching) | 56 | 14 | 23 |
| R3.H2 density (reaching) | 38 | 10 | 13 |

## 3. The spine we were given, verified

Under R1.H1, step R1.H1.R1.H1 (Twalways) states: for n ≥ 10000 in the 13
residue classes {27, 31, 39, 47, 63, 71, 79, 91, 95, 103, 111, 123, 127} mod
128, an orbit that never descends below n and is unbounded must reach a time t
with 3^(#odd steps before t) < 2^(#even steps before t). Its child split:
- R1.H1.R1.H1.R1.H1 (SOLVED): the finite half — for residues r < 1024 in the
  13 classes and outside a 64-element hard list (verified count: 64 residues;
  it contains 703), a crossing time t exists with at most 10 even steps
  before it.
- R1.H1.R1.H1.R1.H2 (OPEN): the hard-residue half — n % 1024 in that same
  64-element list, under four extra hypotheses including the density window
  (∀ t > 0: 5t < 13o ∧ 13e < 8t ∧ o ≤ e + 1) and a mod-2^k non-crossing
  hypothesis for all k. Six steps in the tree carry the 5t < 13o / 13e < 8t
  window; one descendant of this step is solved, the rest open.

## 4. Our lab's open core (from labs/wst-collatz-lab/STATE.md, Dec 30, 2026)

Our target is the descent form, equivalent by strong induction: for all
n > 1 some iterate C^k(n) < n, for the accelerated odd-only map
T(n) = (3n+1)/2^{v2(3n+1)}. Two roots, both OPEN:
- P1 — universal crossing existence: every odd n produces a crossing
  2^{A_k} > 3^k (A_k the cumulative division count). Computational side:
  envelope attainment Amin(k) = t_k verified for all wide targets except
  k = 254 (t_254 = 403), searched unattained through n ≈ 1.107 × 10^11 and
  widening (runs 1370–1373); finite prefix line closed to 100,001.
- P2 — crossing sufficiency: descent AT the first crossing (τ_W = τ_D, the
  hard direction). Candidate bound N = Rg·(D−P) − S ≥ D−P verified on all
  5,185 classes in range, 0 violations; joint-window probes at 377
  consecutive UNEXERCISED pairs (run 1373); eight terminal-minimum cutoff
  windows stand: n = 703 (k = 41, 82, 94), 1055 (41, 82, 94), 1407 (94),
  2111 (94).
- Realizability programme: R(W_k) (least genuine realizer of a witness word)
  vs U(W_k) (upper bound from the non-descent inequalities); R > U excludes
  a residue class from non-descending realization. The all-ones word is the
  worked boundary case (realized finitely by 2^k − 1, by no fixed integer
  infinitely — the −1 2-adic point).
- Lean assets (accelerated map, fleet-verified, axioms clean): universal
  descent-forcing at step 2 (a_1 = 1, a_2 ≥ 3) and step 3 (a_1 = 1,
  a_2 ∈ {1,2}, a_2 + a_3 ≥ 4); the a_1 = 1 residual ladder narrowed to the
  three prefixes (1,1,1), (1,1,2), (1,2,1) with a 647-singleton residual at
  prefix 24 over starts ≤ 100,001.
- Checked input: WCAS compiled-kernel s_min = 3 coverage continuous to
  624,400,001 odd starts (WCAS note 20261230-2337, independently re-verified).

## 5. Mapping

### (a) Two decompositions of the same conjecture
- The desk's 3^o < 2^e is our crossing 2^{A_k} > 3^k in unaccelerated
  coordinates. At the moment the k-th odd term of the accelerated orbit has
  been divided out, the unaccelerated orbit has taken exactly o = k odd
  steps and e = A_k even steps; between odd steps e only grows, so a
  crossing time exists in their sense iff one exists in ours. Same event,
  two clocks.
- The top-level cuts differ. The desk leads with boundedness (R1.H1) plus
  cycle classification (R1.H2), or a finite base plus hard-class crossing
  (R2), or density (R3). We lead with descent: crossing existence (P1) and
  descent at the crossing (P2) under strong induction. Their cycle
  hypothesis R1.H2 is a standalone classification theorem; our nearest
  counterpart, the periodic-block exclusion (expanding blocks excluded by
  the divisibility D^j | (P−D)n + S for all j, contracting blocks by the
  rational fixed point), excludes indefinitely non-crossing periodic
  witness behaviour but does not classify cycles of the map. Their density
  reduction R3 has no counterpart in our lab at all.
- Their R2.H2 weighted condition 3001^o < 2^e · 1000^o is a crossing with
  rational slack — the same shape as our envelope comparisons, restricted
  to four residue classes mod 32.
- Their density window 5t < 13o ∧ 13e < 8t ∧ o ≤ e + 1 reduces (with
  e = t − o) to 5/13 < o/t ≲ 1/2. The crossing threshold is
  o/t < log 2 / (log 2 + log 3) ≈ 0.3869; 5/13 ≈ 0.3846 sits just below
  it. The window therefore isolates near-critical non-descending orbits —
  in accelerated language, orbits whose average witness ā approaches
  log2(3) ≈ 1.5850 without crossing. The 8-point leaf R1.H1.R2.H2.R1.H2
  asks for a time j with 27·(#odd accelerated steps) ≤ 17j in the hard
  classes mod 1024: an average-witness bound with 27/17 ≈ 1.588, a rational
  approximation to log2(3) from above — our envelope language verbatim,
  wearing their formalism.

### (b) Where our machinery could plausibly speak
- Finite residue checks: our prefix ladders, cutoff windows, and
  Lean-proved descent-forcing lemmas are exactly the shape of the desk's
  one solved deep leaf (R1.H1.R1.H1.R1.H1). But as stated, ZERO of the 319
  open leaves is a finite check: every open leaf is a universal statement
  over n with residue side conditions. Our machinery therefore speaks to
  leaf proof strategies — split a leaf by residues mod 2^j until the
  subgoals are finite — not to any leaf verbatim.
- Non-descending-orbit obstructions: our P2 candidate bound and the
  R > U exclusion are the same genre as the hypotheses the desk's
  R1.H1.R1.H1.R1.H2 subtree is built from (never-descending + unbounded +
  density window ⇒ contradiction). Our near-critical analysis (envelope
  attainment, P2 windows) addresses the same orbit class their density
  window isolates.
- Shared hard residues — verified: our eight cutoff windows start at
  n ∈ {703, 1055, 1407, 2111}. Reduced mod 1024 these are
  703, 31, 383, 63 — ALL FOUR lie in the desk's 64-element hard-residue
  list of R1.H1.R1.H1.R1.H1 / R1.H1.R1.H1.R1.H2 (703 appears there
  literally; the others as their residues). Two independent decompositions
  single out the same residue classes: both are the classes that survive
  longest without descending at small moduli. The value 703 also recurs in
  open-step residue lists in the R2.H2 branch (lists of 19 and 45
  residues).

### (c) What each side has that the other does not
Desk-only: cycle classification as a top-level hypothesis (R1.H2, 178
steps); the density route (R3, both halves open); a machine-checked
reduction skeleton whose internal implications are already formalized —
when a desk leaf falls, the closure propagates through checked Lean mains.
Lab-only: crossing sufficiency P2 (descent AT the first crossing; the desk
needs only existence of a good time and folds the rest into its reduction
mains); the realizability theory (minimum realizers, the R vs U exclusion,
the 2-adic boundary); per-word-length envelope attainment (the k = 254
frontier); the terminal-minimum windows as explicit (n, k, t) triples; and
raw computational reach (census to 100,001 exhaustive; s_min coverage to
6.24 × 10^8) far beyond the desk's solved finite base n < 1000 — held by
us as evidence and Lean lemmas, not as desk-formalized steps.

### (d) Bottom line
- In desk terms: we hold no kernel-qualified proof of any desk step, and
  the desk's frontier is not finite — it is 319 open universal leaves in
  295 distinct statement shapes, most at 1 point, under three independent
  reductions, every one of which is open at the top (R1.H1, R1.H2, R2.H2,
  R3.H1, R3.H2 all unsolved; only the finite base R2.H1 is closed).
  "Solving Collatz" on the desk decomposes, today, into closing any one
  reduction's two hypotheses — and each hypothesis has itself fragmented
  into dozens of bespoke leaves.
- In our terms: the lab still needs a general argument at the
  near-critical core — why an orbit whose average witness tends to
  log2(3) from the non-crossing side cannot persist — discharged either as
  P1 in general, or as P2 in general, or as the realizability exclusion
  R > U for every non-descending candidate word. The desk tree is three
  independent sightings of that same wall: boundedness open with 129
  leaves beneath it, the hard-class crossing open, the density route open
  on both sides. Their density window (5/13 < o/t), our envelope and
  cutoff windows, and the shared hard residues mod 1024 (703, 31, 383,
  63) are three descriptions of one obstruction. Neither decomposition
  has yet produced a finite frontier; ours terminates at two universal
  roots, theirs at 319 universal leaves.

## Appendix A — all 319 open leaves

Full statements verbatim in docs/LTS-COLLATZ-TREE-20261230.json. Glosses
below are the first 110 characters of each statement, whitespace-normalized.

| leaf (suffix) | depth (levels) | points | statement gloss |
|---|---|---|---|
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H1 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 1024 ∈ ([27, 71, 103, 223] : List ℕ) → (0x201120317111000120112011410041010000002171… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H2 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 1024 ∈ ([319, 359, 411, 487] : List ℕ) → (0x1004101201120317111004161112011410000406… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H3 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 1024 ∈ ([559, 623, 703, 839] : List ℕ) → (0x3171110001201120114100410100000021711141… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H4 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 1024 ∈ ([871, 927, 959, 1023] : List ℕ) → (0xfffffffffeffeffeeffffffffefffffefffffed… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 1024 ∈ ([63, 91, 111, 167] : List ℕ) → (0x9d505980c9521f599d54df59125b5f599d505b0912… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H2 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 1024 ∈ ([231, 327, 415, 447] : List ℕ) → (0xe68fefeff7eeeff3ffefefeff7ea6ff37fefefea… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H3 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 1024 ∈ ([511, 539, 679, 763] : List ℕ) → (0x4804480450401040400000085c4450505844480c… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H4 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 1024 ∈ ([795, 859, 895, 1007] : List ℕ) → (0xc4440105844480450401050584440085c445050… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H1.R1.H1 | 7 | 1 | ∀ (n : ℕ), n % 2 = 0 → 10000 ≤ n → n % 8192 ∈ ([31, 47, 127, 155, 159, 251, 495, 603, 639, 991, 1055, 1151, 1… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H1.R1.H2 | 7 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 10000 ≤ n → n % 8192 ∈ ([31, 47, 127, 155, 159, 251, 495, 603, 639, 991, 1055, 1151, 1… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H2 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 8192 ∈ ([2207, 2299, 2511, 2543, 2651, 2687, 2767, 2847, 2927, 3103, 3199, 3227, 323… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H3 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 8192 ∈ ([4127, 4143, 4255, 4347, 4399, 4591, 4639, 4699, 4735, 4815, 4895, 5087, 515… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H3.R1.H4 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 8192 ∈ ([6111, 6175, 6191, 6271, 6303, 6395, 6639, 6783, 6863, 6943, 7135, 7199, 729… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H4.R1.H1 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 8192 ∈ ([239, 283, 479, 667, 671, 743, 751, 767, 831, 1263, 1279, 1307, 1407, 1503, … |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H4.R1.H2 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 8192 ∈ ([2303, 2527, 2715, 2719, 2791, 2799, 2815, 2879, 2983, 3263, 3279, 3311, 332… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H4.R1.H3 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 8192 ∈ ([4351, 4379, 4575, 4763, 4767, 4839, 4847, 4863, 5311, 5359, 5375, 5403, 550… |
| R1.H1.R1.H1.R1.H2.R1.H2.R1.H4.R1.H4 | 6 | 1 | ∀ n : ℕ, 10000 ≤ n → n % 8192 ∈ ([6427, 6527, 6623, 6759, 6811, 6887, 6895, 6911, 6975, 7163, 7359, 7407, 742… |
| R1.H1.R1.H1.R1.H2.R2.H2.R1.H2.R1.H1 | 6 | 1 | ∀ (n : ℕ), n % 2 = 0 → 11000 < n → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 20… |
| R1.H1.R1.H1.R1.H2.R2.H2.R1.H2.R1.H2 | 6 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 11000 < n → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 20… |
| R1.H1.R1.H1.R2.H2.R2.H1.R1.H1 | 5 | 2 | ∀ N : ℕ, N ≤ 300 → ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n → n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127] :… |
| R1.H1.R1.H1.R2.H2.R2.H1.R1.H2.R1.H1 | 6 | 1 | ∀ (N : ℕ), N % 2 = 0 → 300 < N → ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n → n % 256 ∈ ([27, 31, 47, 63, 71, 91, 10… |
| R1.H1.R1.H1.R2.H2.R2.H1.R1.H2.R1.H2.R1.H1 | 7 | 1 | ∀ (N : ℕ), N % 2 = 0 → N % 2 ≠ 0 → 300 < N → ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n → n % 256 ∈ ([27, 31, 47, 63… |
| R1.H1.R1.H1.R2.H2.R2.H1.R1.H2.R1.H2.R1.H2 | 7 | 1 | ∀ (N : ℕ), N % 2 ≠ 0 → N % 2 ≠ 0 → 300 < N → ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n → n % 256 ∈ ([27, 31, 47, 63… |
| R1.H1.R1.H1.R2.H2.R2.H2.R1.H1 | 5 | 2 | ∀ N : ℕ, N ≤ 300 → ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n → n % 256 ∈ ([155, 159, 167, 191, 207, 223, 231, 239, … |
| R1.H1.R1.H1.R2.H2.R2.H2.R1.H2.R1.H1 | 6 | 1 | ∀ (N : ℕ), N % 2 = 0 → 300 < N → ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n → n % 256 ∈ ([155, 159, 167, 191, 207, 2… |
| R1.H1.R1.H1.R2.H2.R2.H2.R1.H2.R1.H2.R1.H1 | 7 | 1 | ∀ (N : ℕ), N % 2 = 0 → N % 2 ≠ 0 → 300 < N → ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n → n % 256 ∈ ([155, 159, 167,… |
| R1.H1.R1.H1.R2.H2.R2.H2.R1.H2.R1.H2.R1.H2 | 7 | 1 | ∀ (N : ℕ), N % 2 ≠ 0 → N % 2 ≠ 0 → 300 < N → ∃ k : ℕ, ∀ n : ℕ, n ≤ N → 10000 ≤ n → n % 256 ∈ ([155, 159, 167,… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.R1.H1 | 6 | 1 | ∃ M : ℕ, 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → let L := ([27,71,103,223,319,359,411,487,559,703,839,871,927,95… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.R1.H2 | 6 | 1 | ∃ M : ℕ, 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → let L := ([1583,1863,1895,1951,2119,2151,2367,2407,2459,2535,26… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.R1.H3 | 6 | 1 | ∃ M : ℕ, 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → let L := ([4167,4415,4583,4799,4935,4967,5055,5119,5147,5223,54… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.R1.H4.R1.H1 | 7 | 1 | ∃ (M : ℕ), M % 2 = 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → let L := ([2047,2887,3695,3775,3943,4031,4095,412… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.R1.H4.R1.H2 | 7 | 1 | ∃ (M : ℕ), M % 2 ≠ 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → let L := ([2047,2887,3695,3775,3943,4031,4095,412… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H1 | 6 | 1 | let L : List ℕ := [7707,7583,7335,7279,7039,6823,5447,5351,5211,4991,4607,4511,4263,4207,3931,3867,3583,3519,… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2 | 6 | 1 | let L : List ℕ := [2495,2375,2215,2159,2139,2111,1919,1535,1439,795,447,327,91,7963,7679,7615,6939,6655,6591,… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H3 | 6 | 1 | let L : List ℕ := [5915,5567,5535,2943,511,167,111,8175,8063,8027,7931,7231,7151,6907,6311,6255,6207,6015,565… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H4 | 6 | 1 | let L : List ℕ := [5231,4891,4775,4635,4543,4423,4187,3751,3611,3487,3399,3303,3239,3183,3163,2727,2463,2279,… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R1.H1.R1.H1 | 7 | 1 | ∃ (M : ℕ), M % 2 = 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 8192 ∈ ([31, 47, 127, 155, 159, 251, 495, 603… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R1.H1.R1.H2 | 7 | 1 | ∃ (M : ℕ), M % 2 ≠ 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 8192 ∈ ([31, 47, 127, 155, 159, 251, 495, 603… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R1.H2.R1.H1 | 7 | 1 | ∃ (M : ℕ), M % 2 = 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 8192 ∈ ([2207, 2299, 2511, 2543, 2651, 2687, … |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R1.H2.R1.H2 | 7 | 1 | ∃ (M : ℕ), M % 2 ≠ 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 8192 ∈ ([2207, 2299, 2511, 2543, 2651, 2687, … |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R1.H3.R1.H1 | 7 | 1 | ∃ (M : ℕ), M % 2 = 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 8192 ∈ ([4127, 4143, 4255, 4347, 4399, 4591, … |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R1.H3.R1.H2 | 7 | 1 | ∃ (M : ℕ), M % 2 ≠ 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 8192 ∈ ([4127, 4143, 4255, 4347, 4399, 4591, … |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R1.H4.R1.H1 | 7 | 1 | ∃ (M : ℕ), M % 2 = 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 8192 ∈ ([6111, 6175, 6191, 6271, 6303, 6395, … |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R1.H4.R1.H2 | 7 | 1 | ∃ (M : ℕ), M % 2 ≠ 0 ∧ 10000000000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 8192 ∈ ([6111, 6175, 6191, 6271, 6303, 6395, … |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H4.R1.H1 | 6 | 1 | let L : List ℕ := [7839,7407,7359,6911,6895,6811,6623,6399,6383,6351,6055,5863,5403,4767,4575,4335,3823,3739,… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H4.R1.H2 | 6 | 1 | let L : List ℕ := [2791,2043,1791,1695,1639,1503,1407,1279,767,751,743,667,283,7423,6887,5887,5791,4863,4847,… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H4.R1.H3 | 6 | 1 | let L : List ℕ := [3311,2527,2287,1307,1263,8187,7999,7919,7835,7783,7647,7551,7451,7163,6975,6759,6527,6427,… |
| R1.H1.R1.H2.R1.H2.R1.H2.R1.H4.R1.H4 | 6 | 1 | let L : List ℕ := [5503,5375,5311,4839,4379,4351,4303,4287,4007,3815,3743,3279,3263,2983,2815,2799,2719,2715,… |
| R1.H1.R1.H2.R2.H2.R1.H1 | 4 | 4 | ∃ (M : ℕ), M % 2 = 0 ∧ 10000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155,… |
| R1.H1.R1.H2.R2.H2.R1.H2.R1.H1 | 5 | 2 | ∃ (M : ℕ), M % 2 = 0 ∧ M % 2 ≠ 0 ∧ 10000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 11… |
| R1.H1.R1.H2.R2.H2.R1.H2.R1.H2 | 5 | 2 | ∃ (M : ℕ), M % 2 ≠ 0 ∧ M % 2 ≠ 0 ∧ 10000 ≤ M ∧ ∀ n t : ℕ, M ≤ n → n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 11… |
| R1.H1.R2.H2.R1.H2 | 3 | 8 | let T := fun v : ℕ => if v % 2 = 0 then v / 2 else (3 * v + 1) / 2 ∀ n : ℕ, 1000 ≤ n → n % 1024 ∈ ([27, 31, 4… |
| R1.H1.R2.H2.R2.H1.R1.H2.R1.H1.R1.H1.R1.H1 | 7 | 1 | ∀ (n : ℕ), n % 2 = 0 → 300 < n → n%4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703, 751, 76… |
| R1.H1.R2.H2.R2.H1.R1.H2.R1.H1.R1.H1.R1.H2 | 7 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 300 < n → n%4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703, 751, 76… |
| R1.H1.R2.H2.R2.H1.R1.H2.R1.H1.R1.H2.R1.H1 | 7 | 1 | ∀ (n : ℕ), n % 2 = 0 → 300 < n → n%4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703, 751, 76… |
| R1.H1.R2.H2.R2.H1.R1.H2.R1.H1.R1.H2.R1.H2 | 7 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 300 < n → n%4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703, 751, 76… |
| R1.H1.R2.H2.R2.H1.R1.H2.R1.H2 | 5 | 2 | ∀ n : ℕ, 300<n → n%4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703, 751, 763, 799, 859, 871… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1 | 8 | 1 | ∀ n:ℕ,300<n→n%4608∈[167,347,743,1607]→n%73728∉[6143,347,815,1535,1607,1787,1823,2075,2471,2975,3119,3911,4091… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2 | 8 | 1 | ∀ n:ℕ,300<n→n%4608∈[1787,1895,2075,2471]→n%73728∉[6143,347,815,1535,1607,1787,1823,2075,2471,2975,3119,3911,4… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2 | 20 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1 | 26 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2 | 26 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1 | 27 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2 | 27 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 26 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1 | 25 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1 | 26 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2 | 26 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1 | 25 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2 | 25 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1 | 25 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2 | 25 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2 | 22 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2 | 21 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2 | 21 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1 | 21 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2 | 21 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1.H2 | 21 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 19 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 18 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2 | 16 | 1 | ∀ n:ℕ,300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643,60251,64859]→… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 16 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1 | 15 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 15 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1 | 14 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 14 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1 | 17 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1 | 18 | 1 | ∀ (n:ℕ), n % 2 = 0 → n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,3721… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 18 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,3721… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 17 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1.H2 | 18 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,3721… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H1 | 18 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H2 | 18 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.R1.H1 | 19 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1.R1.H2 | 19 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H1.R1.H1 | 20 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H1.R1.H2.R1.H2 | 21 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,3721… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H1.R1.H1.R1.H2 | 22 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H1.R1.H2.R1.H2 | 22 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2 | 22 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,3721… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1 | 15 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1.H2.R1.H1 | 16 | 1 | ∀ (n:ℕ), n % 2 = 0 → n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,3721… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1.H2.R1.H2 | 16 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,3721… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1 | 14 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2 | 14 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=14→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H1 | 12 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=5→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.H2 | 12 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=347→n%27=5→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,55643… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H3.R1.H1 | 12 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=347→n%27=23→n%73728∉[347,4955,9563,14171,18779,23387,27995,37211,46427,5564… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H3.R1.H2.R1.H2 | 13 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608=347→n%27=23→n%73728∉[347,4955,9563,14171,18779,23387,27995,3721… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1 | 12 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=1607→n%27=14→n%73728∉[1607,6215,10823,15431,20039,29255,38471,47687,52295,5… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2 | 12 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=1607→n%27=14→n%73728∉[1607,6215,10823,15431,20039,29255,38471,47687,52295,5… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1 | 12 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=1607→n%27=5→n%73728∉[1607,6215,10823,15431,20039,29255,38471,47687,52295,56… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2 | 12 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=1607→n%27=5→n%73728∉[1607,6215,10823,15431,20039,29255,38471,47687,52295,56… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2.R1.H3 | 11 | 1 | ∀ n:ℕ,300<n→n%4608=1607→n%27=23→n%73728∉[1607,6215,10823,15431,20039,29255,38471,47687,52295,56903,66119,7072… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1 | 10 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608∈[167,347,743,1607]→n%73728∉[347,1607,4955,6215,9383,9563,10823,13991,14171,… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.H2.R1.H2.R1.H2 | 11 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608∈[167,347,743,1607]→n%73728∉[347,1607,4955,6215,9383,9563,10823,… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1 | 12 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=2075→n%73728∉[2075,6683,15899,25115,34331,43547,52763,61979,71195]→n%124416… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2 | 12 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → 300<n→n%4608=2075→n%73728∉[2075,6683,15899,25115,34331,43547,52763,61979,71195]→n%124416… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H1.R1.H2 | 11 | 1 | ∀ n:ℕ,300<n→n%4608=2075→n%73728∉[2075,6683,15899,25115,34331,43547,52763,61979,71195]→n%124416∉[2075,85019]→n… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H2.R1.H1.R1.H1 | 12 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608=1787→n%73728∉[1787,20219,29435,34043,38651,43259,57083,70907]→n%124416∉[616… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1 | 13 | 1 | ∀ (n:ℕ), n % 2 = 0 → n % 2 ≠ 0 → 300<n→n%4608=1787→n%73728∉[1787,20219,29435,34043,38651,43259,57083,70907]→n… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H2.R1.H1.R1.H2.R1.H2 | 13 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608=1787→n%73728∉[1787,20219,29435,34043,38651,43259,57083,70907]→n… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R1.H2.R1.H2 | 11 | 1 | ∀ n:ℕ,300<n→n%4608=1787→n%73728∉[1787,20219,29435,34043,38651,43259,57083,70907]→n%124416∉[61691,103163]→n%14… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1 | 10 | 1 | ∀ (n:ℕ), n % 2 = 0 → 300<n→n%4608∈[1787,1895,2075,2471]→n%73728∉[1787,2075,2471,6683,7079,11687,15899,16295,2… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H1 | 11 | 1 | ∀ (n:ℕ), n % 2 = 0 → n % 2 ≠ 0 → 300<n→n%4608∈[1787,1895,2075,2471]→n%73728∉[1787,2075,2471,6683,7079,11687,1… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2 | 11 | 1 | ∀ (n:ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 300<n→n%4608∈[1787,1895,2075,2471]→n%73728∉[1787,2075,2471,6683,7079,11687,1… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H2 | 6 | 1 | ∀ n : ℕ, 300 < n → n%4608 ∈ ([239,671,815,959,1535,1823]:List ℕ) → n%73728 ∉ ([347,815,1535,1607,1787,1823,20… |
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H2.R1.H2 | 6 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 300 < n → n%4608 ∈ ([2543,2651,2687,2975,3119,3227,3263,3695,3839,3911,4091,4127,4199,… |
| R1.H1.R3.H2 | 2 | 16 | let T := fun x : ℕ => if x % 2 = 0 then x / 2 else (3*x+1)/2 ∀ M : ℕ, ∃ m ≥ M, ∀ n : ℕ, 32^m ≤ n → n < 2*32^m… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 = 0 → 100000 ≤ n → n % 8192 ∈ ([27, 47, 155, 239, 251, 415,… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 ≠ 0 → 100000 ≤ n → n % 8192 ∈ ([27, 47, 155, 239, 251, 415,… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H1.R1.H2 | 6 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), 100000 ≤ n → n % 8192 ∈ ([2279, 2287, 2299, 2463, 2511, 2727, 275… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H1.R1.H3.R1.H2 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 ≠ 0 → 100000 ≤ n → n % 8192 ∈ ([4123, 4143, 4335, 4347, 451… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H1.R1.H4.R1.H1 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 = 0 → 100000 ≤ n → n % 8192 ∈ ([6171, 6191, 6383, 6395, 670… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H1.R1.H4.R1.H2 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 ≠ 0 → 100000 ≤ n → n % 8192 ∈ ([6171, 6191, 6383, 6395, 670… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H2.R1.H1 | 6 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), 100000 ≤ n → n % 8192 ∈ ([167, 223, 283, 487, 603, 763, 871, 895,… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H2.R1.H2.R1.H1 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 = 0 → 100000 ≤ n → n % 8192 ∈ ([2767, 2811, 2847, 2919, 292… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H2.R1.H2.R1.H2 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 ≠ 0 → 100000 ≤ n → n % 8192 ∈ ([2767, 2811, 2847, 2919, 292… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H2.R1.H3.R1.H1 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 = 0 → 100000 ≤ n → n % 8192 ∈ ([4379, 4399, 4583, 4639, 469… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H2.R1.H3.R1.H2 | 7 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), n % 2 ≠ 0 → 100000 ≤ n → n % 8192 ∈ ([4379, 4399, 4583, 4639, 469… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H2.R1.H4 | 6 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), 100000 ≤ n → n % 8192 ∈ ([6311, 6351, 6367, 6427, 6863, 6907, 694… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H3.R1.H1 | 6 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), 100000 ≤ n → n % 1024 ∈ ([91, 127, 319, 359] : List ℕ) → (0x6fac8… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H3.R1.H2 | 6 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), 100000 ≤ n → n % 1024 ∈ ([383, 447, 495, 511] : List ℕ) → (0xffd7… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H3.R1.H3 | 6 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), 100000 ≤ n → n % 1024 ∈ ([615, 667, 743, 795] : List ℕ) → (0xeee3… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H3.R1.H4 | 6 | 1 | ∀ (n k : ℕ) (b : ℕ → Bool) (o e c : ℕ → ℕ), 100000 ≤ n → n % 1024 ∈ ([831, 927, 935, 1007] : List ℕ) → (0xc44… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H4.R1.H1 | 6 | 1 | let L : List ℕ := [7839,7359,7327,7279,7271,6767,6623,6399,5759,5447,5279,5223,5151,4935,4767,4735,4575,4207]… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H4.R1.H2 | 6 | 1 | let L : List ℕ := [4167,3327,3103,2687,2459,2375,2159,2151,2111,1695,1503,1279,991,327,159,31,7807,7423] ∀ (n… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H4.R1.H3 | 6 | 1 | let L : List ℕ := [6471,5791,4255,3231,3175,2527,2207,1663,1055,639,111,7647,7579,7231,7199,7135,6783,6555,62… |
| R1.H2.R1.H3.R1.H2.R1.H3.R1.H4.R1.H4 | 6 | 1 | let L : List ℕ := [4719,4423,4351,4287,4127,3743,3695,3399,3263,3183,2887,2719,2671,2303,2119,1863,1351,1183,… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H1.R1.H1 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → let j := ([27,319,927,1127,1583,2047,2751,3099,3631,4095,4583,5055,5479,6143,6767,727… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H1.R1.H2 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → let j := ([71,487,959,1343,1863,2151,2919,3175,3775,4123,4719,5119,5679,6171,6847,752… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H1.R1.H3 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → let j := ([103,703,1023,1383,1895,2459,3007,3391,3943,4167,4935,5147,5991,6367,7167,7… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H1.R1.H4 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → let j := ([223,871,1051,1511,1951,2535,3071,3431,3999,4415,4967,5223,6079,6463,7195,7… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H2.R1.H1.R1.H1 | 9 | 1 | ∀ (n k : ℕ), n % 2 = 0 → 600000 ≤ n → n % 8192 ∈ ([63, 91, 111, 167, 327, 415, 447, 511, 763, 795, 859, 895, … |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H2.R1.H1.R1.H2 | 9 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → 600000 ≤ n → n % 8192 ∈ ([63, 91, 111, 167, 327, 415, 447, 511, 763, 795, 859, 895, … |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H2.R1.H2.R1.H1 | 9 | 1 | ∀ (n k : ℕ), n % 2 = 0 → 600000 ≤ n → n % 8192 ∈ ([2159, 2215, 2279, 2375, 2463, 2495, 2559, 2727, 2811, 2843… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H2.R1.H2.R1.H2 | 9 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → 600000 ≤ n → n % 8192 ∈ ([2159, 2215, 2279, 2375, 2463, 2495, 2559, 2727, 2811, 2843… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H2.R1.H3.R1.H1 | 9 | 1 | ∀ (n k : ℕ), n % 2 = 0 → 600000 ≤ n → n % 8192 ∈ ([4187, 4207, 4263, 4423, 4511, 4543, 4607, 4635, 4775, 4891… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H2.R1.H3.R1.H2 | 9 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → 600000 ≤ n → n % 8192 ∈ ([4187, 4207, 4263, 4423, 4511, 4543, 4607, 4635, 4775, 4891… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H2.R1.H4 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → n % 8192 ∈ ([6235, 6255, 6311, 6471, 6591, 6655, 6823, 6907, 6939, 7039, 7151, 7231, … |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H3.R1.H1 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → n % 1024 ∈ ([31, 47, 127, 155] : List ℕ) → (0x8a080208090089018b8888020b0889008a08000… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H3.R1.H2 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → n % 1024 ∈ ([159, 251, 303, 463] : List ℕ) → (0x28200820240224062e2220082c22240228200… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H3.R1.H3 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → n % 1024 ∈ ([495, 543, 603, 639] : List ℕ) → (0xffaf9a3b8a3fdfbbbfcfffbb8f9fdfa9ffeff… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H3.R1.H4 | 8 | 1 | ∀ n k : ℕ, 600000 ≤ n → n % 1024 ∈ ([719, 799, 879, 991] : List ℕ) → (0x1120317111410120112031711100012011201… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H4.R1.H1.R1.H1 | 9 | 1 | ∀ (n k : ℕ), n % 2 = 0 → 600000 ≤ n → n % 8192 ∈ ([239, 283, 479, 667, 671, 743, 751, 767, 831, 1263, 1279, 1… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H4.R1.H1.R1.H2 | 9 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → 600000 ≤ n → n % 8192 ∈ ([239, 283, 479, 667, 671, 743, 751, 767, 831, 1263, 1279, 1… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H4.R1.H2.R1.H1 | 9 | 1 | ∀ (n k : ℕ), n % 2 = 0 → 600000 ≤ n → n % 8192 ∈ ([2303, 2527, 2715, 2719, 2791, 2799, 2815, 2879, 2983, 3263… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H4.R1.H2.R1.H2 | 9 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → 600000 ≤ n → n % 8192 ∈ ([2303, 2527, 2715, 2719, 2791, 2799, 2815, 2879, 2983, 3263… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H4.R1.H3.R1.H1 | 9 | 1 | ∀ (n k : ℕ), n % 2 = 0 → 600000 ≤ n → n % 8192 ∈ ([4351, 4379, 4575, 4763, 4767, 4839, 4847, 4863, 5311, 5359… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H4.R1.H3.R1.H2 | 9 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → 600000 ≤ n → n % 8192 ∈ ([4351, 4379, 4575, 4763, 4767, 4839, 4847, 4863, 5311, 5359… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H4.R1.H4.R1.H1 | 9 | 1 | ∀ (n k : ℕ), n % 2 = 0 → 600000 ≤ n → n % 8192 ∈ ([6427, 6527, 6623, 6759, 6811, 6887, 6895, 6911, 6975, 7163… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R1.H4.R1.H4.R1.H2 | 9 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → 600000 ≤ n → n % 8192 ∈ ([6427, 6527, 6623, 6759, 6811, 6887, 6895, 6911, 6975, 7163… |
| R1.H2.R1.H3.R2.H3.R1.H3.R1.H3.R1.H2.R2.H2 | 7 | 1 | ∀ n k : ℕ, 645423 ≤ n → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R1.H4.R1.H3 | 7 | 1 | ∀ n : ℕ, 2735000 ≤ n → n < 3350000 → (let p := (fun p : ℕ × ℕ => if p.1 < 16777216 ∨ p.1 % 2 = 1 then p else … |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R1.H4.R1.H4 | 7 | 1 | ∀ n k o e : ℕ, 3350000 ≤ n → (let p := (fun p : ℕ × ℕ => if p.1 < 16777216 ∨ p.1 % 2 = 1 then p else if p.2 %… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H1 | 6 | 1 | ∀ x k : ℕ, 0 < k → collatzStep^[k] x = x → (∀ i < k, 3149150839155122112940 ≤ collatzStep^[i] x) → let S := (… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H2 | 6 | 1 | ∀ O E : ℕ, 3^O < 2^E → 2^E * 3149150839155122112940000000^O ≤ 9447452517465366338820722533^O → 103768467013*O… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H3.R1.H1.R1.H1 | 8 | 1 | ∀ (n : ℕ), n % 2 = 0 → 600000 ≤ n → n ≤ 1574575419577561356470 → n < 3149150839155122112940 → ∃ i : ℕ, collat… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H3.R1.H1.R1.H2.R1.H1 | 9 | 1 | ∀ (n : ℕ), n % 2 = 0 → n % 2 ≠ 0 → 600000 ≤ n → n ≤ 1574575419577561356470 → n < 3149150839155122112940 → ∃ i… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H3.R1.H1.R1.H2.R1.H2 | 9 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 600000 ≤ n → n ≤ 1574575419577561356470 → n < 3149150839155122112940 → ∃ i… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H3.R1.H2.R1.H1.R1.H1 | 9 | 1 | ∀ (n : ℕ), n % 2 = 0 → 1574575419577561356470 < n → n ≤ 3149150839155122712940 → n < 3149150839155122112940 →… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H3.R1.H2.R1.H1.R1.H2.R1.H2 | 10 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 1574575419577561356470 < n → n ≤ 3149150839155122712940 → n < 314915083915… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H4.R1.H1 | 7 | 1 | ∀ (n k : ℕ), n % 2 = 0 → 3149150839155122112940 ≤ n → 355504839929 ≤ k → collatzStep^[k] n = n → let S := (ra… |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H4.R1.H2.R1.H1 | 8 | 1 | ∀ (n k : ℕ), n % 2 = 0 → n % 2 ≠ 0 → 3149150839155122112940 ≤ n → 355504839929 ≤ k → collatzStep^[k] n = n → … |
| R1.H2.R1.H3.R3.H3.R1.H2.R1.H3.R2.H4.R1.H2.R1.H2 | 8 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 3149150839155122112940 ≤ n → 355504839929 ≤ k → collatzStep^[k] n = n → … |
| R1.H2.R1.H3.R3.H3.R1.H2.R2.H1 | 5 | 1 | ∀ n k o e : ℕ, 350000 ≤ n → n < 80497519 → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167,… |
| R1.H2.R1.H3.R3.H3.R1.H2.R2.H2 | 5 | 1 | ∀ n k o e : ℕ, 80497519 ≤ n → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 22… |
| R1.H2.R1.H3.R3.H3.R2.H2.R1.H1 | 5 | 1 | ∀ (n k o e : ℕ), n % 2 = 0 → 100000 ≤ n → n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 1… |
| R1.H2.R1.H3.R3.H3.R2.H2.R1.H2.R1.H2 | 6 | 1 | ∀ (n k o e : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 100000 ≤ n → n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155,… |
| R1.H2.R2.H2.R1.H2.R1.H1 | 4 | 4 | ∀ (bs : List ℕ), Nonempty (List ℕ) → let D : ℤ := (2 : ℤ) ^ (bs.sum + 1) - (3 : ℤ) ^ (bs.length + 1) let C : … |
| R1.H2.R2.H2.R1.H2.R1.H2 | 4 | 4 | ∀ (bs : List ℕ), ¬ Nonempty (List ℕ) → let D : ℤ := (2 : ℤ) ^ (bs.sum + 1) - (3 : ℤ) ^ (bs.length + 1) let C … |
| R1.H2.R2.H2.R1.H2.R2.H1 | 4 | 4 | ∀ bs : List ℕ, let D : ℤ := (2 : ℤ) ^ (bs.sum + 1) - (3 : ℤ) ^ (bs.length + 1) let C : ℤ := (List.foldr (fun … |
| R1.H2.R2.H2.R1.H2.R2.H2 | 4 | 4 | ∀ bs : List ℕ, let D : ℤ := (2 : ℤ) ^ (bs.sum + 1) - (3 : ℤ) ^ (bs.length + 1) let C : ℤ := (List.foldr (fun … |
| R1.H2.R2.H2.R2.H2.R1.H1.R1.H1 | 5 | 2 | ∀ (u v : ℕ), u % 2 = 0 → 0 < u → 0 < v → u ≤ v → ∀ bs : List ℕ, bs.length+1 = 665*u + 2301*v → bs.sum+1 = 105… |
| R1.H2.R2.H2.R2.H2.R1.H1.R1.H2.R1.H1 | 6 | 1 | ∀ (u v : ℕ), u % 2 = 0 → u % 2 ≠ 0 → 0 < u → 0 < v → u ≤ v → ∀ bs : List ℕ, bs.length+1 = 665*u + 2301*v → bs… |
| R1.H2.R2.H2.R2.H2.R1.H1.R1.H2.R1.H2 | 6 | 1 | ∀ (u v : ℕ), u % 2 ≠ 0 → u % 2 ≠ 0 → 0 < u → 0 < v → u ≤ v → ∀ bs : List ℕ, bs.length+1 = 665*u + 2301*v → bs… |
| R1.H2.R2.H2.R2.H2.R1.H2.R1.H2.R1.H1.R1.H1 | 7 | 1 | ∀ (u v : Nat), u % 2 = 0 → 0 < u → 0 < v → v < u → 5 * v < 4 * u → 2 * u < 41 * v → u ≤ 2 * v → v ≤ 94 → ∀ bs… |
| R1.H2.R2.H2.R2.H2.R1.H2.R1.H2.R1.H1.R1.H2.R1.H1 | 8 | 1 | ∀ (u v : Nat), u % 2 = 0 → u % 2 ≠ 0 → 0 < u → 0 < v → v < u → 5 * v < 4 * u → 2 * u < 41 * v → u ≤ 2 * v → v… |
| R1.H2.R2.H2.R2.H2.R1.H2.R1.H2.R1.H1.R1.H2.R1.H2 | 8 | 1 | ∀ (u v : Nat), u % 2 ≠ 0 → u % 2 ≠ 0 → 0 < u → 0 < v → v < u → 5 * v < 4 * u → 2 * u < 41 * v → u ≤ 2 * v → v… |
| R1.H2.R2.H2.R2.H2.R1.H2.R1.H2.R1.H2.R1.H1 | 7 | 1 | ∀ (u v : Nat), u % 2 = 0 → 0 < u → 0 < v → v < u → 5 * v < 4 * u → 2 * u < 41 * v → 2 * v < u → ∀ bs : List N… |
| R1.H2.R2.H2.R2.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H1 | 8 | 1 | ∀ (u v : Nat), u % 2 = 0 → u % 2 ≠ 0 → 0 < u → 0 < v → v < u → 5 * v < 4 * u → 2 * u < 41 * v → 2 * v < u → ∀… |
| R1.H2.R2.H2.R2.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2 | 8 | 1 | ∀ (u v : Nat), u % 2 ≠ 0 → u % 2 ≠ 0 → 0 < u → 0 < v → v < u → 5 * v < 4 * u → 2 * u < 41 * v → 2 * v < u → ∀… |
| R1.H2.R3.H2.R1.H2.R1.H1 | 4 | 4 | ∀ (n k : ℕ), n % 2 = 0 → 1 < n → 0 < k → collatzStep^[k] n = n → (∀ i : ℕ, n ≤ collatzStep^[i] n) → let o := … |
| R1.H2.R3.H2.R1.H2.R1.H2.R1.H2.R1.H2 | 6 | 1 | ∀ (n k : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → n % 2 ≠ 0 → 1 < n → 0 < k → collatzStep^[k] n = n → (∀ i : ℕ, n ≤ collat… |
| R1.H2.R3.H2.R2.H3.R1.H1 | 4 | 2 | ∀ n r u t : ℕ, n%24 = 11 → 1 ≤ r → n+5 = 8^r*u → u%8 ≠ 0 → collatzStep^[t] (9^r*u-5) = n → let e := ((Finset.… |
| R1.H2.R3.H2.R2.H3.R1.H2.R1.H1 | 5 | 1 | ∀ (n r u t : ℕ), n % 2 = 0 → n%1536 = 1531 → 3 ≤ r → n+5 = 8^r*u → u%8 ≠ 0 → (∀ i, collatzStep^[i] n % 24 ≠ 1… |
| R1.H2.R3.H2.R2.H3.R1.H2.R1.H2.R1.H1 | 6 | 1 | ∀ (n r u t : ℕ), n % 2 = 0 → n % 2 ≠ 0 → n%1536 = 1531 → 3 ≤ r → n+5 = 8^r*u → u%8 ≠ 0 → (∀ i, collatzStep^[i… |
| R1.H2.R3.H2.R2.H3.R1.H2.R1.H2.R1.H2 | 6 | 1 | ∀ (n r u t : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → n%1536 = 1531 → 3 ≤ r → n+5 = 8^r*u → u%8 ≠ 0 → (∀ i, collatzStep^[i… |
| R2.H2.R1.H3.R1.H3.R1.H1.R1.H2 | 5 | 1 | ∀ n : ℕ, 50000 ≤ n → n % 1024 ∈ ([31, 71, 127, 223, 239, 251, 327, 411] : List ℕ) → n % 8192 ∉ ([1247, 1435, … |
| R2.H2.R1.H3.R1.H3.R1.H1.R1.H3.R1.H1 | 6 | 1 | ∀ (n : ℕ), n % 2 = 0 → 50000 ≤ n → n % 1024 ∈ ([463, 487, 495, 623, 719, 839, 927, 1023] : List ℕ) → n % 8192… |
| R2.H2.R1.H3.R1.H3.R1.H1.R1.H3.R1.H2.R1.H1 | 7 | 1 | ∀ (n : ℕ), n % 2 = 0 → n % 2 ≠ 0 → 50000 ≤ n → n % 1024 ∈ ([463, 487, 495, 623, 719, 839, 927, 1023] : List ℕ… |
| R2.H2.R1.H3.R1.H3.R1.H1.R1.H3.R1.H2.R1.H2 | 7 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 50000 ≤ n → n % 1024 ∈ ([463, 487, 495, 623, 719, 839, 927, 1023] : List ℕ… |
| R2.H2.R1.H3.R1.H3.R1.H2.R1.H1 | 5 | 1 | ∀ n : ℕ, 50000 ≤ n → let j := ([27,671,1007,1503,1883,2715,3327,3823,4575,4839,5659,6623,6887,7423,7839,8219,… |
| R2.H2.R1.H3.R1.H3.R1.H2.R1.H2 | 5 | 1 | ∀ n : ℕ, 50000 ≤ n → let j := ([63,743,1051,1691,2111,2811,3583,3931,4607,4847,5791,6655,6895,7647,7919,8255,… |
| R2.H2.R1.H3.R1.H3.R1.H2.R1.H3 | 5 | 1 | ∀ n : ℕ, 50000 ≤ n → let j := ([511,751,1255,1695,2527,3055,3739,4123,4763,5147,6171,6811,7151,7679,8027,8703… |
| R2.H2.R1.H3.R1.H3.R1.H2.R1.H4 | 5 | 1 | ∀ n : ℕ, 50000 ≤ n → let j := ([667,763,1279,1767,2559,3099,3751,4351,4767,5351,6399,6823,7195,7707,8175,8859… |
| R2.H2.R1.H3.R1.H3.R1.H2.R3.H1 | 5 | 1 | ∀ n : ℕ, 50000 ≤ n → n % 1024 ∈ ([27, 63, 231, 255, 479, 511, 539, 667, 671, 679, 743, 751, 763, 859, 1007] :… |
| R2.H2.R1.H3.R1.H3.R1.H2.R3.H2 | 5 | 1 | ∀ n : ℕ, 50000 ≤ n → n % 1024 ∈ ([27, 63, 231, 255, 479, 511, 539, 667, 671, 679, 743, 751, 763, 859, 1007] :… |
| R2.H2.R1.H3.R1.H3.R1.H3.R1.H1 | 5 | 1 | let L : List ℕ := [47,4143,5167,6191,103,1127,2151,3175,5223,6247,7271,155,1179,3227,7323,159,1183,2207,3231,… |
| R2.H2.R1.H3.R1.H3.R1.H3.R1.H2 | 5 | 1 | let L : List ℕ := [2215,3239,4263,5287,6311,7335,283,1307,3355,4379,5403,6427,7451,3375,4399,5423,7471,359,13… |
| R2.H2.R1.H3.R1.H3.R1.H3.R1.H3 | 5 | 1 | let L : List ℕ := [7527,3615,4639,5663,7711,559,1583,3631,4655,5679,6703,7727,639,1663,2687,3711,4735,5759,67… |
| R2.H2.R1.H3.R1.H3.R1.H3.R1.H4 | 5 | 1 | let L : List ℕ := [4799,5823,6847,7871,2847,3871,4895,6943,1903,2927,3951,5999,959,3007,4031,5055,6079,7103,8… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H1.R1.H1.R1.H1 | 7 | 1 | ∀ (n : ℕ), n % 2 = 0 → 50000 ≤ n → n % 8192 ∈ ([91, 111, 319, 415, 447, 603, 767, 795, 831, 871, 895, 1115, 1… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H1.R1.H1.R1.H2.R1.H1 | 8 | 1 | ∀ (n : ℕ), n % 2 = 0 → n % 2 ≠ 0 → 50000 ≤ n → n % 8192 ∈ ([91, 111, 319, 415, 447, 603, 767, 795, 831, 871, … |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H1.R1.H1.R1.H2.R1.H2 | 8 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 50000 ≤ n → n % 8192 ∈ ([91, 111, 319, 415, 447, 603, 767, 795, 831, 871, … |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H1.R1.H2.R1.H1 | 7 | 1 | ∀ (n : ℕ), n % 2 = 0 → 50000 ≤ n → n % 8192 ∈ ([1407, 1439, 1471, 1627, 1639, 1791, 1819, 1895, 1919, 1959, 2… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H1.R1.H2.R1.H2 | 7 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 50000 ≤ n → n % 8192 ∈ ([1407, 1439, 1471, 1627, 1639, 1791, 1819, 1895, 1919, 1959, 2… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H2.R1.H1 | 6 | 1 | ∀ (n : ℕ), n % 2 = 0 → 50000 ≤ n → n % 8192 ∈ ([2159, 2255, 2367, 2463, 2495, 2651, 2815, 2843, 2879, 2919, 2… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H2.R1.H2 | 6 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 50000 ≤ n → n % 8192 ∈ ([2159, 2255, 2367, 2463, 2495, 2651, 2815, 2843, 2879, 2919, 2… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H3.R1.H1 | 6 | 1 | ∀ (n : ℕ), n % 2 = 0 → 50000 ≤ n → n % 8192 ∈ ([4287, 4303, 4415, 4511, 4543, 4699, 4863, 4891, 4967, 4991, 5… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H3.R1.H2 | 6 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 50000 ≤ n → n % 8192 ∈ ([4287, 4303, 4415, 4511, 4543, 4699, 4863, 4891, 4967, 4991, 5… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H4.R1.H1 | 6 | 1 | ∀ (n : ℕ), n % 2 = 0 → 50000 ≤ n → n % 8192 ∈ ([6351, 6463, 6527, 6591, 6759, 6911, 6939, 6975, 7015, 7039, 7… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H4.R1.H2.R1.H1 | 7 | 1 | ∀ (n : ℕ), n % 2 = 0 → n % 2 ≠ 0 → 50000 ≤ n → n % 8192 ∈ ([6351, 6463, 6527, 6591, 6759, 6911, 6939, 6975, 7… |
| R2.H2.R1.H3.R1.H3.R1.H4.R1.H4.R1.H2.R1.H2 | 7 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 50000 ≤ n → n % 8192 ∈ ([6351, 6463, 6527, 6591, 6759, 6911, 6939, 6975, 7… |
| R2.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1 | 6 | 1 | ∀ (n : ℕ), n % 2 = 0 → 32768 ≤ n → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 20… |
| R2.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H2.R1.H2 | 7 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 32768 ≤ n → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, … |
| R2.H2.R1.H3.R2.H2.R1.H2.R1.H2 | 5 | 1 | ∀ n : ℕ, 32768 ≤ n → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231, 2… |
| R2.H2.R1.H3.R2.H2.R1.H2.R2.H1.R1.H1 | 6 | 1 | ∀ (n : ℕ), n % 2 = 0 → n % 4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703, 751, 763, 799, … |
| R2.H2.R1.H3.R2.H2.R1.H2.R2.H1.R1.H2 | 6 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 4608 ∈ ([31, 91, 103, 127, 283, 415, 511, 559, 583, 667, 679, 703, 751, 763, 799, … |
| R2.H2.R1.H3.R2.H2.R1.H2.R2.H2.R1.H1 | 6 | 1 | ∀ n : ℕ, ∀ p ∈ ([(167, [0, 1, 4, 5, 6, 8, 10, 12, 13, 14, 15, 16, 20, 21, 22, 24, 26, 30, 32, 33, 36, 37, 38,… |
| R2.H2.R1.H3.R2.H2.R1.H2.R2.H2.R1.H2 | 6 | 1 | ∀ n : ℕ, ∀ p ∈ ([(1535, [0, 1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 2… |
| R2.H2.R1.H3.R2.H2.R1.H2.R2.H2.R1.H3 | 6 | 1 | ∀ n : ℕ, ∀ p ∈ ([(2543, [0, 1, 2, 3, 4, 8, 9, 10, 12, 14, 18, 20, 21, 24, 25, 26, 28, 32, 33, 34, 35, 36, 37,… |
| R2.H2.R1.H3.R2.H2.R1.H2.R2.H2.R1.H4 | 6 | 1 | ∀ n : ℕ, ∀ p ∈ ([(3695, [0, 1, 2, 5, 6, 7, 9, 11, 13, 14, 15, 16, 17, 21, 22, 23, 25, 27, 31, 33, 34, 37, 38,… |
| R2.H2.R1.H3.R2.H2.R1.H2.R3.H1.R1.H1 | 6 | 1 | ∀ n : ℕ, 32768 ≤ n → n ≤ 33768 → n % 4096 ≠ 27 → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159… |
| R2.H2.R1.H3.R2.H2.R1.H2.R3.H1.R1.H2.R1.H1 | 7 | 1 | ∀ (n : ℕ), n % 2 = 0 → 33768 < n → n % 4096 ≠ 27 → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 1… |
| R2.H2.R1.H3.R2.H2.R1.H2.R3.H1.R1.H2.R1.H2.R1.H2.R1.H1 | 9 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 33768 < n → n % 4096 ≠ 27 → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 1… |
| R2.H2.R1.H3.R2.H2.R1.H2.R3.H1.R1.H2.R1.H2.R1.H2.R1.H2 | 9 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 33768 < n → n % 4096 ≠ 27 → n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 1… |
| R2.H2.R1.H3.R2.H2.R1.H2.R3.H2.R1.H1.R1.H1 | 7 | 1 | ∀ q k u e v : ℕ, q ≤ 150 → 8 ≤ q → q % 3 ≠ 2 → q % 16 ∉ ([4, 5, 9, 11, 13] : List ℕ) → 138 + 19683 * q = 2 ^ … |
| R2.H2.R1.H3.R2.H2.R1.H2.R3.H2.R1.H1.R1.H2 | 7 | 1 | ∀ q k u e v : ℕ, 150 < q → q ≤ 300 → 8 ≤ q → q % 3 ≠ 2 → q % 16 ∉ ([4, 5, 9, 11, 13] : List ℕ) → 138 + 19683 … |
| R2.H2.R1.H3.R2.H2.R1.H2.R3.H2.R1.H2 | 6 | 1 | ∀ q k u e v : ℕ, 300 < q → 8 ≤ q → q % 3 ≠ 2 → q % 16 ∉ ([4, 5, 9, 11, 13] : List ℕ) → 138 + 19683 * q = 2 ^ … |
| R2.H2.R2.H2.R1.H1.R1.H2.R1.H1 | 5 | 1 | ∀ n : ℕ, 2000 < n → n ≤ 4000 → n % 256 ∈ ([27, 31, 47, 63, 71] : List ℕ) → Nat.testBit 0x22102b8022a0a8b020b0… |
| R2.H2.R2.H2.R1.H1.R1.H2.R1.H2 | 5 | 1 | ∀ n : ℕ, 4000 < n → n % 256 ∈ ([27, 31, 47, 63, 71] : List ℕ) → Nat.testBit 0x22102b8022a0a8b020b012a022b2202… |
| R2.H2.R2.H2.R1.H2.R1.H1.R1.H1 | 5 | 1 | ∀ n : ℕ, 1000 ≤ n → n ≤ 1150 → n % 256 ∈ ([91, 103, 111, 127, 155] : List ℕ) → Nat.testBit 0x6040201700454153… |
| R2.H2.R2.H2.R1.H2.R1.H1.R1.H2 | 5 | 1 | ∀ n : ℕ, 1150 < n → n ≤ 1300 → n % 256 ∈ ([91, 103, 111, 127, 155] : List ℕ) → Nat.testBit 0x6040201700454153… |
| R2.H2.R2.H2.R1.H2.R1.H2.R1.H2 | 5 | 1 | ∀ n : ℕ, 2600 < n → n % 256 ∈ ([91, 103, 111, 127, 155] : List ℕ) → Nat.testBit 0x604020170045415360416027604… |
| R2.H2.R2.H2.R1.H3.R1.H2 | 4 | 2 | ∀ n : ℕ, 2000 < n → n % 256 ∈ ([159, 167, 191, 207, 223] : List ℕ) → Nat.testBit 0x21a022a0283020100b8022a0a9… |
| R2.H2.R2.H2.R1.H4.R1.H1.R1.H1 | 5 | 1 | ∀ (n : ℕ), n % 2 = 0 → 1000 ≤ n → n ≤ 1300 → n % 256 ∈ ([231, 239, 251, 255] : List ℕ) → Nat.testBit 0xffeffe… |
| R2.H2.R2.H2.R1.H4.R1.H1.R1.H2 | 5 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 1000 ≤ n → n ≤ 1300 → n % 256 ∈ ([231, 239, 251, 255] : List ℕ) → Nat.testBit 0xffeffe… |
| R2.H2.R2.H2.R1.H4.R1.H2.R1.H1 | 5 | 1 | ∀ (n : ℕ), n % 2 = 0 → 1300 < n → n % 256 ∈ ([231, 239, 251, 255] : List ℕ) → Nat.testBit 0xffeffefeffffdafef… |
| R2.H2.R2.H2.R1.H4.R1.H2.R1.H2 | 5 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → 1300 < n → n % 256 ∈ ([231, 239, 251, 255] : List ℕ) → Nat.testBit 0xffeffefeffffdafef… |
| R2.H2.R2.H2.R2.H1.R1.H1 | 4 | 4 | ∀ n : ℕ, 1000 ≤ n → n ≤ 2000 → n % 256 = 27 → n % 3 ≠ 2 → ∃ k : ℕ, 0 < k ∧ ((Finset.range (1955 * k)).filter … |
| R2.H2.R2.H2.R2.H1.R1.H2.R1.H1 | 5 | 2 | ∀ n : ℕ, 2000 < n → n ≤ 4000 → n % 256 = 27 → n % 3 ≠ 2 → ∃ k : ℕ, 0 < k ∧ ((Finset.range (1955 * k)).filter … |
| R2.H2.R2.H2.R2.H1.R1.H2.R1.H2 | 5 | 2 | ∀ n : ℕ, 4000 < n → n % 256 = 27 → n % 3 ≠ 2 → ∃ k : ℕ, 0 < k ∧ ((Finset.range (1955 * k)).filter (fun i => c… |
| R2.H2.R2.H2.R2.H2.R1.H2.R1.H1 | 5 | 2 | ∀ (n : ℕ), n % 2 = 0 → 2000 < n → n % 256 ∈ ([31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223… |
| R2.H2.R2.H2.R2.H2.R1.H2.R1.H2.R1.H2 | 6 | 1 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 2000 < n → n % 256 ∈ ([31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 1… |
| R2.H2.R2.H2.R3.H1.R1.H1 | 4 | 4 | let F := (fun n : ℕ => if n % 2 = 0 then n / 2 else (3*n+1) / 2) ∀ n : ℕ, 1000 ≤ n → n % 256 ∈ ([27, 31, 47, … |
| R2.H2.R2.H2.R3.H1.R1.H2 | 4 | 4 | let F := (fun n : ℕ => if n % 2 = 0 then n / 2 else (3*n+1) / 2) ∀ n : ℕ, 1000 ≤ n → n % 256 ∈ ([27, 31, 47, … |
| R2.H2.R2.H2.R3.H2.R1.H1 | 4 | 4 | let F := (fun n : ℕ => if n%2=0 then n/2 else (3*n+1)/2) ∀ n p : ℕ, 2<n → 0<p → p=Function.minimalPeriod F n … |
| R2.H2.R2.H2.R3.H2.R1.H2 | 4 | 4 | let F := (fun n : ℕ => if n%2=0 then n/2 else (3*n+1)/2) ∀ n p : ℕ, 2<n → 0<p → p=Function.minimalPeriod F n … |
| R2.H2.R3.H1.R1.H1 | 3 | 8 | ∀ n : ℕ, 1000≤n → (n%32=7 ∨ n%32=15 ∨ n%32=27 ∨ n%32=31) → n%3≠2 → ∀ t p : ℕ, 106≤p → t+p≤18004*(n.log2+1)+60… |
| R2.H2.R3.H1.R1.H2.R1.H1 | 4 | 4 | ∀ (n : ℕ), n % 2 = 0 → 1000≤n → (n%32=7 ∨ n%32=15 ∨ n%32=27 ∨ n%32=31) → n%3≠2 → (∀ i, 1000≤collatzStep^[i] n… |
| R2.H2.R3.H1.R1.H2.R1.H2.R1.H1 | 5 | 2 | ∀ (n : ℕ), n % 2 = 0 → n % 2 ≠ 0 → 1000≤n → (n%32=7 ∨ n%32=15 ∨ n%32=27 ∨ n%32=31) → n%3≠2 → (∀ i, 1000≤colla… |
| R2.H2.R3.H1.R1.H2.R1.H2.R1.H2 | 5 | 2 | ∀ (n : ℕ), n % 2 ≠ 0 → n % 2 ≠ 0 → 1000≤n → (n%32=7 ∨ n%32=15 ∨ n%32=27 ∨ n%32=31) → n%3≠2 → (∀ i, 1000≤colla… |
| R2.H2.R3.H2.R1.H1.R1.H1.R1.H1 | 5 | 2 | ∀ (n : ℕ), n % 2 = 0 → 1000 ≤ n → (n%32=7 ∨ n%32=15 ∨ n%32=27 ∨ n%32=31) → n%3=0 → n%3072 ∈ [27, 603, 795, 11… |
| R2.H2.R3.H2.R1.H1.R1.H1.R1.H2 | 5 | 2 | ∀ (n : ℕ), n % 2 ≠ 0 → 1000 ≤ n → (n%32=7 ∨ n%32=15 ∨ n%32=27 ∨ n%32=31) → n%3=0 → n%3072 ∈ [27, 603, 795, 11… |
| R2.H2.R3.H2.R1.H1.R1.H2.R1.H1 | 5 | 2 | ∀ (n : ℕ), n % 2 = 0 → 1000 ≤ n → (n%32=7 ∨ n%32=15 ∨ n%32=27 ∨ n%32=31) → n%3=0 → n%3072 ∈ [63, 111, 159, 23… |
| R2.H2.R3.H2.R1.H1.R1.H2.R1.H2 | 5 | 2 | ∀ (n : ℕ), n % 2 ≠ 0 → 1000 ≤ n → (n%32=7 ∨ n%32=15 ∨ n%32=27 ∨ n%32=31) → n%3=0 → n%3072 ∈ [63, 111, 159, 23… |
| R2.H2.R3.H2.R1.H2.R1.H1.R1.H1 | 5 | 2 | ∀ n : ℕ, 1000 ≤ n → (n%32=7 ∨ n%32=15 ∨ n%32=27) → n%3=1 → n%3072 ∉ [79, 223, 271, 319, 463, 607, 655, 847, 8… |
| R2.H2.R3.H2.R1.H2.R1.H1.R1.H2 | 5 | 2 | ∀ n : ℕ, 1000 ≤ n → (n%32=7 ∨ n%32=15 ∨ n%32=27) → n%3=1 → n%3072 ∉ [79, 223, 271, 319, 463, 607, 655, 847, 8… |
| R2.H2.R3.H2.R1.H2.R1.H2.R1.H1.R1.H1 | 6 | 1 | ∀ n : ℕ, 1000 ≤ n → n%32=31 → n%3=1 → n%3072 ∉ [79, 223, 271, 319, 463, 607, 655, 847, 895, 991, 1039, 1087, … |
| R2.H2.R3.H2.R1.H2.R1.H2.R1.H1.R1.H2 | 6 | 1 | ∀ n : ℕ, 1000 ≤ n → n%32=31 → n%3=1 → n%3072 ∉ [79, 223, 271, 319, 463, 607, 655, 847, 895, 991, 1039, 1087, … |
| R2.H2.R3.H2.R1.H2.R1.H2.R1.H1.R1.H3 | 6 | 1 | ∀ n : ℕ, 1000 ≤ n → n%32=31 → n%3=1 → n%3072 ∉ [79, 223, 271, 319, 463, 607, 655, 847, 895, 991, 1039, 1087, … |
| R2.H2.R3.H2.R1.H2.R1.H2.R1.H2 | 5 | 2 | ∀ n : ℕ, 1000 ≤ n → n%32=31 → n%3=1 → n%3072 ∉ [79, 223, 271, 319, 463, 607, 655, 847, 895, 991, 1039, 1087, … |
| R3.H1.R1.H2.R1.H2.R1.H1 | 4 | 4 | ∀ b a c : ℕ, Odd a → ∃ A C : ℕ, Odd A ∧ ∀ k : ℕ, ∃ t : ℕ, collatzStep^[t] (a*(2^b*k)+c) = A*k+C |
| R3.H1.R1.H2.R1.H2.R1.H2 | 4 | 4 | ∃ b r : ℕ, 0 < b ∧ r < 2^b ∧ ∀ d : ℕ, 0 < d → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K → d * ((range (2^K)).filter (fun x =>… |
| R3.H1.R1.H2.R2.H2.R1.H1.R1.H1 | 5 | 2 | ∀ (d : ℕ), d % 2 = 0 → 0 < d → d ≤ 300 → ∃ M : ℕ, ∀ Z : ℕ, M ≤ Z → d * ((Finset.range Z).filter (fun u => 100… |
| R3.H1.R1.H2.R2.H2.R1.H1.R1.H2 | 5 | 2 | ∀ (d : ℕ), d % 2 ≠ 0 → 0 < d → d ≤ 300 → ∃ M : ℕ, ∀ Z : ℕ, M ≤ Z → d * ((Finset.range Z).filter (fun u => 100… |
| R3.H1.R1.H2.R2.H2.R1.H2.R1.H1 | 5 | 2 | ∀ (d : ℕ), d % 2 = 0 → 300 < d → ∃ M : ℕ, ∀ Z : ℕ, M ≤ Z → d * ((Finset.range Z).filter (fun u => 100000 ≤ u … |
| R3.H1.R1.H2.R2.H2.R1.H2.R1.H2 | 5 | 2 | ∀ (d : ℕ), d % 2 ≠ 0 → 300 < d → ∃ M : ℕ, ∀ Z : ℕ, M ≤ Z → d * ((Finset.range Z).filter (fun u => 100000 ≤ u … |
| R3.H1.R3.H1.R1.H2 | 3 | 5 | ∃ c k₀ : ℕ, 0 < c ∧ ∀ k : ℕ, k₀ ≤ k → 2 ^ k ≤ c * ({n : ℕ / 2 ^ k ≤ n ∧ n < 2 ^ (k + 1) ∧ Odd n ∧ ∃ t : ℕ, Co… |
| R3.H1.R3.H1.R2.H2 | 3 | 5 | ∃ a : ℕ, (∃ t : ℕ, collatzStep^[t] a = 1) ∧ ∃ d k₀ : ℕ, 0 < d ∧ ∀ k : ℕ, k₀ ≤ k → 3 ^ k ≤ d * ((Finset.range … |
| R3.H1.R3.H2.R1.H2.R1.H1 | 4 | 2 | ∃ (C : ℝ), C ≤ 1 ∧ ∀ K : ℕ, (∑ k ∈ Finset.range K, (({n : ℕ / 2 ^ k ≤ n ∧ n < 2 ^ (k + 1) ∧ ((∃ t : ℕ, Collat… |
| R3.H1.R3.H2.R1.H2.R1.H2 | 4 | 2 | ∃ (C : ℝ), ¬ C ≤ 1 ∧ ∀ K : ℕ, (∑ k ∈ Finset.range K, (({n : ℕ / 2 ^ k ≤ n ∧ n < 2 ^ (k + 1) ∧ ((∃ t : ℕ, Coll… |
| R3.H1.R3.H2.R2.H2.R1.H1 | 4 | 2 | ∃ C : ℝ, ∀ N : ℕ, (∑ n ∈ range N, if n % 2 = 0 ∧ (∃ t : ℕ, collatzStep^[t] n = 1) ∧ (∃ t : ℕ, collatzStep^[t]… |
| R3.H1.R3.H2.R2.H2.R1.H2 | 4 | 2 | ∃ C : ℝ, ∀ N : ℕ, (∑ n ∈ range N, if n % 2 = 1 ∧ (∃ t : ℕ, collatzStep^[t] n = 1) ∧ (∃ t : ℕ, collatzStep^[t]… |
| R3.H1.R3.H2.R2.H2.R3.H1 | 4 | 2 | Summable (fun k : ℕ => if (∃ t : ℕ, collatzStep^[t] (12*k+3) = 1) ∧ ¬ (∃ t : ℕ, collatzStep^[t] (12*k+5) = 1)… |
| R3.H1.R3.H2.R2.H2.R3.H2 | 4 | 2 | Summable (fun k : ℕ => if (∃ t : ℕ, collatzStep^[t] (12*k+9) = 1) ∧ ¬ (∃ t : ℕ, collatzStep^[t] (12*k+11) = 1… |
| R3.H1.R4.H2.R1.H2.R1.H2.R1.H1.R1.H1 | 6 | 1 | ∀ d : ℕ, 0 < d → d ≤ 300 → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → (d : ℚ) * ∑ j ∈ range k, (((Ico (2^j) (2^(j+1))).filter … |
| R3.H1.R4.H2.R1.H2.R1.H2.R1.H1.R1.H2 | 6 | 1 | ∀ d : ℕ, 300 < d → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → (d : ℚ) * ∑ j ∈ range k, (((Ico (2^j) (2^(j+1))).filter (fun n :… |
| R3.H1.R4.H2.R1.H2.R1.H2.R1.H2.R1.H1.R1.H1 | 7 | 1 | ∀ (d M : ℕ), d % 2 = 0 → d ≤ 300 → 0 < d → ∃ k : ℕ, M ≤ k ∧ (d : ℚ) * ∑ j ∈ range k, ((((Ico (2^j) (2^(j+1)))… |
| R3.H1.R4.H2.R1.H2.R1.H2.R1.H2.R1.H1.R1.H2 | 7 | 1 | ∀ (d M : ℕ), d % 2 ≠ 0 → d ≤ 300 → 0 < d → ∃ k : ℕ, M ≤ k ∧ (d : ℚ) * ∑ j ∈ range k, ((((Ico (2^j) (2^(j+1)))… |
| R3.H1.R4.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H1 | 7 | 1 | ∀ d M : ℕ, 300 < d → d ≤ 600 → 0 < d → ∃ k : ℕ, M ≤ k ∧ (d : ℚ) * ∑ j ∈ range k, ((((Ico (2^j) (2^(j+1))).ima… |
| R3.H1.R4.H2.R1.H2.R1.H2.R1.H2.R1.H2.R1.H2 | 7 | 1 | ∀ d M : ℕ, 600 < d → 0 < d → ∃ k : ℕ, M ≤ k ∧ (d : ℚ) * ∑ j ∈ range k, ((((Ico (2^j) (2^(j+1))).image (fun n … |
| R3.H1.R4.H2.R2.H2.R1.H1.R1.H2.R1.H1 | 6 | 1 | let bits := fun (n L : ℕ) => n ≤ 2^L ∧ (L = 0 ∨ 2^(L-1) < n) let word := fun (m k : ℕ) (x e : ℕ→ℕ) => x 0 = m… |
| R3.H1.R4.H2.R2.H2.R1.H1.R1.H2.R1.H2 | 6 | 1 | let bits := fun (n L : ℕ) => n ≤ 2^L ∧ (L = 0 ∨ 2^(L-1) < n) let word := fun (m k : ℕ) (x e : ℕ→ℕ) => x 0 = m… |
| R3.H1.R4.H2.R2.H2.R1.H2 | 4 | 4 | ∀ d M : ℕ, 300 < d → 0 < d → ∃ k : ℕ, M ≤ k ∧ (d : ℚ) * ∑ m ∈ @Finset.filter ℕ (fun m => 13 ≤ m ∧ (m % 6 = 1 … |
| R3.H2.R1.H3.R1.H2.R1.H2 | 4 | 2 | ∃ r C X₀ : ℕ, 6 < r ∧ ∀ X : ℕ, X₀ ≤ X → (Set.ncard {m : ℕ / m ≤ X ∧ m % 2 = 1 ∧ ¬ 3 ∣ m ∧ ¬ ∃ d k0 : ℕ, 0 < d… |
| R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1 | 6 | 1 | ∀ c B : ℕ, c ≤ 150 → 0 < c → ∃ j : ℕ, B < 2 ^ j ∧ ∀ S : Finset ℕ, (∀ m ∈ S, m < 2 ^ j ∧ (m % 6 = 1 ∨ m % 6 = … |
| R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H2 | 6 | 1 | ∀ c B : ℕ, 150 < c → c ≤ 300 → 0 < c → ∃ j : ℕ, B < 2 ^ j ∧ ∀ S : Finset ℕ, (∀ m ∈ S, m < 2 ^ j ∧ (m % 6 = 1 … |
| R3.H2.R1.H3.R2.H2.R1.H2.R1.H2.R1.H1 | 6 | 1 | ∀ c B : ℕ, 300 < c → c ≤ 600 → 0 < c → ∃ j : ℕ, B < 2 ^ j ∧ ∀ S : Finset ℕ, (∀ m ∈ S, m < 2 ^ j ∧ (m % 6 = 1 … |
| R3.H2.R1.H3.R2.H2.R1.H2.R1.H2.R1.H2 | 6 | 1 | ∀ c B : ℕ, 600 < c → 0 < c → ∃ j : ℕ, B < 2 ^ j ∧ ∀ S : Finset ℕ, (∀ m ∈ S, m < 2 ^ j ∧ (m % 6 = 1 ∨ m % 6 = … |
| R3.H2.R1.H3.R3.H2.R1.H2.R1.H1.R1.H1 | 6 | 1 | ∀ (c B : ℕ), c % 2 = 0 → c ≤ 300 → 0 < c → ∃ X : ℕ, B < X ∧ ∀ r : ℕ, (r = 1 ∨ r = 5) → ∀ S : Finset ℕ, (∀ m ∈… |
| R3.H2.R1.H3.R3.H2.R1.H2.R1.H1.R1.H2 | 6 | 1 | ∀ (c B : ℕ), c % 2 ≠ 0 → c ≤ 300 → 0 < c → ∃ X : ℕ, B < X ∧ ∀ r : ℕ, (r = 1 ∨ r = 5) → ∀ S : Finset ℕ, (∀ m ∈… |
| R3.H2.R1.H3.R3.H2.R1.H2.R1.H2.R1.H1 | 6 | 1 | ∀ c B : ℕ, 300 < c → c ≤ 600 → 0 < c → ∃ X : ℕ, B < X ∧ ∀ r : ℕ, (r = 1 ∨ r = 5) → ∀ S : Finset ℕ, (∀ m ∈ S, … |
| R3.H2.R1.H3.R3.H2.R1.H2.R1.H2.R1.H2 | 6 | 1 | ∀ c B : ℕ, 600 < c → 0 < c → ∃ X : ℕ, B < X ∧ ∀ r : ℕ, (r = 1 ∨ r = 5) → ∀ S : Finset ℕ, (∀ m ∈ S, m < X ∧ m … |
| R3.H2.R2.H2.R1.H2.R1.H1.R1.H1 | 5 | 2 | ∀ (u : ℕ), u % 2 = 0 → u ≤ 300 → (u % 96 = 17 ∨ u % 96 = 49 ∨ u % 384 = 325) → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N … |
| R3.H2.R2.H2.R1.H2.R1.H1.R1.H2 | 5 | 2 | ∀ (u : ℕ), u % 2 ≠ 0 → u ≤ 300 → (u % 96 = 17 ∨ u % 96 = 49 ∨ u % 384 = 325) → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N … |
| R3.H2.R2.H2.R1.H2.R1.H2.R1.H1 | 5 | 2 | ∀ (u : ℕ), u % 2 = 0 → 300 < u → (u % 96 = 17 ∨ u % 96 = 49 ∨ u % 384 = 325) → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N … |
| R3.H2.R2.H2.R1.H2.R1.H2.R1.H2 | 5 | 2 | ∀ (u : ℕ), u % 2 ≠ 0 → 300 < u → (u % 96 = 17 ∨ u % 96 = 49 ∨ u % 384 = 325) → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N … |

## Appendix B — lab window starts in the desk hard list (verified)

Desk list L (64 residues mod 1024, from R1.H1.R1.H1.R1.H1's statement):
703 ∈ L directly. 1055 mod 1024 = 31 ∈ L. 1407 mod 1024 = 383 ∈ L.
2111 mod 1024 = 63 ∈ L. All four lab terminal-minimum window starts reduce
into L; at mod 128 the same holds (703 mod 128 = 63, 1055 mod 128 = 31,
1407 mod 128 = 127, 2111 mod 128 = 63 — the desk's 13 hard classes mod 128
contain 31, 63, 127).
