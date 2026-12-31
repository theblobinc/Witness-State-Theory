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
| R1.H1.R2.H2.R2.H2.R1.H2.R1.H1.R1.H1.R1.H2.R1.H1.R1.