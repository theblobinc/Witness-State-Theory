# WCAS cross-lab note — Collatz ↔ Hodge bridge probe (Dec 30, 2026)

Work_id: wcas-collatz-hodge-bridge-20261230. Origin: Patrick Kelava's
suggestion (relayed and adopted by Hugh, Dec 30, 2026, 9:01 PM) — combine
the Collatz project into the Hodge pipeline and find where they overlap,
so each speeds the other. Method: the lefttosolve reduction-graph /
prooffinder cheapest-closing-set and leverage engine run over the Collatz
tech tree, plus a WCAS typed-signature audit of R3.H2 finite-system
exactness against Collatz P2 realizability/exclusion, with two transport
tests. All computation exact; all three computations ran on prod3 and
vm1 with byte-identical output files.

## Recovery record

The first dispatched agent for this work_id ended without a report. Its
staging was recovered intact on the recurrence share at
collatzhodge-20261230/ and reused, not recomputed from scratch:
bridge1_analysis.py (sha 4de7556051ed…), margins.py, typetest.py,
dijkstra_layer.py (sha 43a5885e65d7… — byte-identical to the tree's
labs/wst-lefttosolve-lab/src/reduction_graph/dijkstra_layer.py),
hodge_graph.json (sha 8ddd72b729da… — byte-identical to the tree's
REDUCTION-GRAPH-20261230.json export), collatz_graph.json (sha
3cb3618700a1…, built from the Collatz STATE.md "## Tech tree" section;
6 of its 23 hyperedges are flagged "inferred": true in the export
itself), tt-collatz-tree-section.md (the extracted source section).
No output files existed in staging — the scripts had never completed a
run. All results below are from the recovery runs.

## Part 1 — the graph engine over the Collatz tech tree: PROMOTE (method)

The Hodge engine runs unchanged over the Collatz tree. Collatz tree
shape: 53 nodes, 33 recorded, 23 reductions, 11 proof files, 11 closed,
20 frontier leaves, 1 excluded node (TT-P2-CAND804, Inadmissible —
dissolved into TT-P2-IDENT by run 805/probe806; the engine has no
refuted-node state, so it is excluded and recorded, not priced).

- Cheapest closing sets: root TT-P1 costs 3 leaves (TT-P1-ATTAIN-D,
  TT-P1-CYCLE, TT-P1-NONATTAIN); root TT-P2 costs 3 leaves (TT-P2-J1J2,
  TT-P2-QGE2, TT-P2-SKELETON). Single-thread chains: 3 under P1, 11
  under P2.
- Leverage: TT-P2-SKELETON is the deepest shared non-root node (3 of 11
  P2 chains, 27%) and the single highest-leverage Collatz node: proving
  it alone closes P2's entire cheapest set (cost 3 → 0; it removes all
  three leaves). TT-P2-J1J2 and TT-P2-QGE2 each carry closing delta 1.
  Under P1, TT-P1-NONATTAIN lies on 2 of 3 chains.
- Tree-shape contrast with Hodge: the Hodge tree (442 nodes, root
  cheapest cost 1; routes R1 1 / R2 2 / R3 1) has a deep dominant shared
  node — R3.H2.R1.H3 lies on 22 of 28 R3 chains (79%). The Collatz tree
  has NO deep dominant node: its leverage is shallow, concentrated at
  the roots' immediate children. The dominant-shared-obstruction
  phenomenon is a Hodge-tree feature, not a programme-wide one.
- Bookkeeping finding for the Collatz lab: 6 frontier leaves sit under
  no root's unfolding (TT-LEAN-J1J2, TT-LEAN-SMOKE, TT-LEAN-THRESH,
  TT-P2-SHAPE, TT-THRESH-49-76, TT-THRESH-77) — the Lean and threshold
  leaves are not yet wired under either root.

Verdict: PROMOTE the leverage discipline as a shared method (it
identified SKELETON as P2's single point of leverage in one run);
the specific dominant-node structure does not transfer.

## Part 2(a) — defect-proportion transport test: KILL

Definitions (Collatz lab charters): for a first-crossing word class with
least genuine realizer Rg, D = 2^A, P = 3^k, S the mixed sum,
N = Rg·(D−P) − S; candidate bound N ≥ D−P; slack ν = N/(D−P);
defect proportion φ = S/(Rg·(D−P)); margin μ = 1 − φ = N/(Rg·(D−P)).

- The recorded 5,185-class table regenerates exactly: the enumeration
  over odd starts ≤ 100,001 yields 5,185 distinct classes and matches
  the run-894b / probe804 receipts on every checked field
  (receipts_match: true). Extended to ≤ 999,999: 36,021 classes,
  word lengths to k = 37.
- The candidate bound holds on all 36,021 classes: 0 violations of
  N ≥ D−P, 0 classes with N ≤ 0. The slack ν has minimum exactly
  64/23 ≈ 2.783, attained at (Rg 3, A 5, k 2, N 64) — the run-894b
  value — and is never approached again: the ν−1 running-minimum
  envelope consists of a single point (k = 2). The slack is BOUNDED
  AWAY from its threshold.
- The margin μ has running minimum 0.4277 (attained at k = 34) over
  all 36,021 classes. A two-point log-log envelope fit gives
  α̂ ≈ 0.280 (rel0 fit α̂ ≈ 0.722), but with two envelope points this
  is not an established power law; the robust content is that the
  margin stays far from zero across the whole observed range.
- Ancillary exact facts reproduced: min N = 8 (at Rg 9, A 2, k 1);
  min v2(N) = 3 overall and 6 for k ≥ 2 (i.e. 64 | N for k ≥ 2).

The R3.H2 margin question is whether a defect margin can decay like
m^(−α) toward the critical regime. The Collatz classes do not live in
that regime at all: their margins are bounded away from the threshold.
The margin-decay transport from R3 to Collatz P2 is therefore KILLed —
Collatz P2's finite content is the realizability alternative (each
class is realized by its least realizer or excluded by congruences),
not a margin phenomenon.

## Part 2(b) — (j, A_j) DP transport to the R3 coboundary system: KILL

Positive control: the Collatz (j, A_j) DP reproduces the recorded
sub-envelope word counts exactly — 476 at k = 10, 5,936,673 at k = 20,
6,113,392,816,333,320 at k = 41. The machinery is correct on its home
type.

The R3 finite model T4a (labs/wst-hodge-lab/results/
r3ns-finite-test-20261230.py) rebuilds exactly: 14 equations, 21
unknowns, coefficient rank 13, augmented rank 14 — inconsistent.
Incidence structure: 35 vertices, 42 incidences, one component, every
equation of degree exactly 3, every variable of degree exactly 2,
cycle rank 8.

The type mismatch, named exactly:

1. The DP's state is (prefix length j, one scalar A_j) with monotone
   scalar transitions and a per-step threshold comparison. T4a's
   inconsistency is witnessed by a left-kernel (Farkas) functional zE
   of FULL support: zE has all 14 entries nonzero and zE·bE = 1.
   Every equation participates irreducibly in the obstruction.
2. Deleting any single equation restores consistency (14 of 14), and
   every proper prefix of the system in the recorded order is
   consistent: the prefix rank pairs are (j, j) for j = 1..13 and
   split only at the complete system, (13, 14). No prefix-ordered
   scalar-state process can detect the obstruction before the final
   equation arrives; no (j, A_j)-type state summarizes the partial
   systems.
3. The DP counts words — the cardinality of a language of valuation
   prefixes (codomain ℕ). T4a asks whether a rational vector lies in
   a rational column space (a ℚ-linear alternative). Different
   codomains, different deciding objects.

Verdict: KILL. Collatz block-conditioning does not apply to the R3
finite model; the mismatch is exact and structural, not a matter of
implementation. The R3 side's correct instrument is its own Farkas
functional (formalized in lean/HodgeFarkasAlternative.lean).

## Signature audit summary

- R3.H2 finite-system exactness — domain: rational linear systems
  arising from period tables; obstruction: a full-support Farkas
  functional; margin type: polynomial-decay-critical (the open
  question is a decaying margin bound).
- Collatz P2 realizability/exclusion — domain: valuation-word classes
  with least genuine realizers; obstruction: congruence exclusion via
  the identity N = Rg·(D−P) − S; margin type: bounded away
  (min slack exactly 64/23; min margin 0.4277 over 36,021 classes).
- The two signatures match only at the meta-level: both are finite
  exactness alternatives decided by one identity/functional. The
  deciding objects have different types, so no theorem transports in
  either direction. What does transfer is method: the reduction-graph
  leverage analysis (Part 1) and the discipline of rebuilding the
  other lab's finite system exactly before judging (Part 2 controls).

## Receipts

Runs on prod3 and vm1 (host_command, share workdir
collatzhodge-20261230/); output files byte-identical across nodes:
analysis (graph) sha 3d7d938d1b42…, margins sha 4e47295ea069…,
typetest sha 8685700d7130…. Scripts: bridge1_analysis.py sha
4de7556051ed…, margins.py sha 9c9c4e3b6fe4…, typetest.py sha 0cb5a2fbcb90…;
engine dijkstra_layer.py sha 43a5885e65d7… (tree-verbatim); Collatz
graph export sha 3cb3618700a1…; Hodge graph export sha 8ddd72b729da…
(tree-verbatim). Landed beside this note: the Collatz graph export
(-graph.json), the graph analysis (-analysis.json), the margins table
(-margins.json), the type test (-typetest.json).
