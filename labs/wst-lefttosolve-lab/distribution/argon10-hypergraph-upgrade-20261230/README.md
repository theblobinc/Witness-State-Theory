# Argon10 hypergraph upgrade — infinite-to-finite B-hypergraph engine as an external reusable module

Prepared for Patrick Kelava, Dec 30, 2026, in response to your request
(relayed by Hugh): "make sure it upgrades argon10 with the infinite to
finite hypergraph and such as an external reusing module so the
dendritic soma is still used then package it".

## What this is

A drop-in replacement for one file of your lean_to_wasm_hypergraph_suite
v3.1.0 — `lean_wasm_suite/b_hypergraph_engine.py` — plus its test
evidence. Your suite is unchanged in every other respect; the intake
copy we worked from is byte-identical to what you sent (sha256 in the
adjudication record on our side), and all work was done on copies.

The replacement removes the fixed-memory-layout limits of the Layer-2
WASM engine while preserving its interface and its exact semantics:

- **No node cap.** The WASM layout spaced per-node field arrays 4,096
  bytes apart, so fields begin to collide at about 1,024 nodes. The
  upgraded module uses dynamically sized structures; the test evidence
  includes a 5,000-node / 4,999-arc graph solved exactly.
- **No arc cap.** The WASM arc-record region held roughly 4,600 arcs
  before records overwrote the tail array. No such region exists here.
- **Exact weights.** The WASM writer masked weights to 16 bits
  (`max(1, weight) & 0xFFFF`), so a weight of 200,000 reached the solver
  as 3,392 and the run diverged from your own exact-Q cross-check. The
  upgraded module keeps weights as exact integers of arbitrary size.
- **Explicit errors instead of silent overwrite.** Duplicate node ids,
  arcs referencing undeclared nodes, bad status codes, and non-integer
  weights raise `HypergraphInputError` naming the offending record.
- **Still verified.** `solve_and_verify` cross-checks its label-setting
  Dijkstra against an independent worklist-fixpoint computation and
  raises `AssertionError` on any disagreement — the same failure
  surface your firewall produced, with exact rational arithmetic as
  the computation itself rather than as a check on a separate VM run.

## The interface (unchanged)

```python
engine = BHypergraphEngine(vm1, vm2)   # VM handles accepted, now unused
res = engine.solve_and_verify(nodes, arcs, cost_model=0)
rank = engine.rank_open_frontier_bottlenecks(nodes, arcs, root_id)
```

- Nodes: dicts `{"id", "status", "base_cost", "is_infinite",
  "is_target"}` with status 1 = closed/base, 2 = refuted, 3 = open
  (`base_cost`, `is_infinite`, `is_target` optional with the same
  defaults your writer used).
- Arcs: `BHyperarcSpec(arc_id, tails, head, weight, source_module)`
  objects, or dicts/objects with the same fields.
- `solve_and_verify` returns the same keys as v3.1.0: `fuel_used`,
  `cost_model` (`"additive_sum"` / `"max_bottleneck"`), `dist`,
  `parent_arc` (`"BASE"` / arc id / `"UNREACHED"`), `max_target_cost`,
  `cert_infinite_collapsed_to_finite`, `exact_Q_firewall_matched`.
  One additive key, `finite_closure`, reports how many nodes/arcs were
  materialized and how many nodes were reached. Two field meanings are
  now documented pure-Python ones: `fuel_used` counts elementary
  operations (heap pops plus arc firings) instead of WASM fuel;
  `max_target_cost` and the certificate reproduce your verifier
  opcode's semantics exactly (decoded from `op_csr_verify_cert`:
  max over reached targets; certificate = an `is_infinite` target
  exists, all targets reached, no refuted node among targets or their
  parent chains, chains bottoming out at base nodes, distances
  strictly decreasing along parent arcs).
- `rank_open_frontier_bottlenecks` is your construction, unchanged,
  running on the upgraded `solve_and_verify`.

**Drop-in:** copy `b_hypergraph_engine.py` from this bundle over
`lean_wasm_suite/b_hypergraph_engine.py`. Nothing else changes: the
GLOVE MCP extension constructs the engine the same way and its tools
return the same shapes. **Standalone:** the module also imports
outside the suite (it falls back to a local `BHyperarcSpec` and the
same `INF_DIST = 1073741823` constant), so it can be reused as a
general B-hypergraph solver.

## What "infinite to finite" means here, concretely

`solve_and_verify` accepts any iterable for `nodes` and `arcs` —
including generators and other lazily produced, potentially unbounded
descriptions. The engine first materializes and validates the finite
description actually presented (`materialize_finite`), then computes
the finite closure reachable from the seeded base nodes: the set of
nodes that receive a finite distance, reported in `finite_closure`.
Nodes flagged `is_infinite` participate like any others; the
`cert_infinite_collapsed_to_finite` flag reports, with your verifier's
semantics, when the infinite-flagged targets have all collapsed to
finite distances. There is no size at which the layout silently
degrades: input too large for memory fails as an ordinary Python
memory error, not as corrupted results.

## The dendritic soma

Your words were that "the dendritic soma is still used". Plainly: the
terms *soma*, *dendritic*, and *dendrite* do not appear anywhere in
the suite as delivered — we grepped the full tree. Our identification,
flagged as ours: the component that plays that role is the persistent
Argon10 triage core, `Argon10TriageEngine` in
`argon10_triage_and_firewall.py` — the part that integrates the 16D
feature extraction into a decision through the deterministic Siegert
spiking codebook (`spiking_margin_q16`, `neural_mode =
"deterministic_siegert_codebook"`, with the optional PyTorch
`Argon10ManifoldNetwork` path behind it). It is the integrator body
of the system; the hypergraph engine is one of the Layer-2 tools
behind it.

That component is preserved exactly: this upgrade does not modify
`argon10_triage_and_firewall.py`, the Layer-1 module, the compiler,
or the firewall, and the call path is unchanged —

- before: GLOVE dispatch → `Argon10TriageEngine` (triage, Layer-1
  WASM) and `BHypergraphEngine` → Layer-2 WASM program (fixed layout);
- after: GLOVE dispatch → `Argon10TriageEngine` (untouched) and
  `BHypergraphEngine` → the upgraded module in this bundle (exact
  rational SBT-Dijkstra, dynamically sized).

Note the triage engine and the hypergraph engine are siblings under
the GLOVE dispatch in v3.1.0 — Argon10 itself does not call the
engine directly; the interface of record is the one the GLOVE
extension and your test 3 use, and that is the interface preserved.

## Semantics preserved deliberately

- Base nodes seed at `base_cost` when `base_cost < INF_DIST`; an arc
  fires only when every tail has settled; the candidate is
  `max(1, weight)` plus the sum (cost model 0) or maximum (cost
  model 1) of tail distances, and counts only when strictly below
  `INF_DIST`. Weights below 1 are still clamped to 1, as in your
  reference.
- Refuted (status 2) nodes poison every arc that lists them as a
  tail, and refuted heads never receive a distance.
- An arc with an empty tail list never fires. This is your v3.1.0
  behaviour (the arc appears in no tail adjacency list, in both the
  WASM program and the exact-Q reference); we preserved it rather
  than silently changing your semantics, and flag it here so the
  choice is visible.

## Verification (receipts in `evidence/`)

- **Your suite's tests, baseline vs upgraded.** Pristine copy:
  7/7 pass. Copy with only `b_hypergraph_engine.py` replaced:
  7/7 pass (`suite-tests-baseline.txt`, `suite-tests-upgraded.txt`).
- **Cap-breaking** (`cap-breaking-run.txt`, re-runnable via
  `tests/test_upgrade_cap_breaking.py`): on a 5,000-node / 4,999-arc
  chain with weights to 70,000, the original engine raises its own
  firewall-mismatch assertion (the fixed layout corrupts the WASM
  run); the upgraded module returns distances matching the
  closed form for all 5,000 nodes (target distance 294,987) in
  about 0.1 s. On a single arc of weight 200,000, the original
  engine's WASM run computes 3,402 (= 10 + (200,000 & 0xFFFF)) and
  raises the same assertion against its own reference value
  200,010; the upgraded module returns 200,010. Randomized
  cross-checks (300 nodes, 900 arcs, weights to 10^6, both cost
  models) match an independent naive fixpoint on every distance.
- **Scale check on a real graph** (`hodge-scale-run.txt`,
  `tests/test_upgrade_hodge_scale.py`): our 442-node / 159-arc
  wp-hodge-conjecture reduction graph through this interface —
  the finite-distance set is exactly the graph's 249 proved/closed
  nodes, the open root stays unreached, discharging the root's
  recorded cheapest leaf (one leaf) closes the root and its whole
  recorded cheapest chain, and with all 92 frontier leaves
  discharged, all 442 distances match an independent fixpoint under
  both cost models. The frontier-ranking entry point ranks all 92
  open leaves against the root.

## Known limits

- Pure Python: the 5,000-node chain solves in ~0.1 s and the
  442-node graph's ranking (92 leaves × several solves) in ~1.3 s,
  but `rank_open_frontier_bottlenecks` is quadratic-ish in the leaf
  count by construction (yours), and very large graphs will be
  slower than a compiled solver. Distances are exact at any size.
- The internal cross-verification doubles the solve work; that is
  the price of keeping `solve_and_verify` a verifying entry point.
- Layer 1 (the Argon10 triage WASM, 64-node cap) is untouched and
  out of scope, as are the other suite tools.

## Provenance and licence

The suite, its interface, and its semantics are Patrick Kelava's.
This module's implementation is ours (the WST programme), MIT
licensed, adapting the cheapest-closing-set Dijkstra design of our
prooffinder/reduction-graph engine to his interface. File hashes for
everything in this bundle are in `PACKAGING-MANIFEST.json`.
