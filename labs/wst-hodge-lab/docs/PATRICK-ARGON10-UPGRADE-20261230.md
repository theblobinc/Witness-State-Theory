# Patrick Argon10 hypergraph upgrade — build and landing record (Dec 30, 2026)

Work_id: `patrick-argon10-hypergraph-upgrade-20261230`. Request: Patrick
Kelava's, relayed by Hugh Dec 30, 2026, 9:25 PM — "make sure it upgrades
argon10 with the infinite to finite hypergraph and such as an external
reusing module so the dendritic soma is still used then package it and
send me when you got time". The package is for Hugh to relay to Patrick.
No GitHub push was made; Patrick was not contacted. The intake originals
(`upstream/patrick-lean-wasm-suite-20261230/`) are byte-identical and
untouched; all build and test work was done on copies.

## What was built

A drop-in replacement for one file of Patrick's lean_to_wasm_hypergraph
suite v3.1.0 — `lean_wasm_suite/b_hypergraph_engine.py` — as a standalone,
externally reusable module. It replaces the Layer-2 WASM engine, whose
fixed memory layout capped the graph at roughly 1,024 nodes (per-node
field arrays spaced 4,096 bytes apart collide), roughly 4,600 arcs
(arc records overwrite the tail array), and silently truncated weights
to 16 bits (`max(1, weight) & 0xFFFF`). The upgraded module uses
dynamically sized structures (no node cap, no arc cap), keeps weights
as exact integers of arbitrary size, accepts any iterable for nodes and
arcs including generators (the "infinite to finite" input contract),
materializes the finite closure, and raises `HypergraphInputError`
naming the offending record on malformed input (duplicate node ids,
arcs referencing undeclared nodes, bad status codes, non-integer
weights) instead of silently overwriting. `solve_and_verify`
cross-checks its label-setting Dijkstra against an independent
worklist-fixpoint computation and raises `AssertionError` on any
disagreement.

## Interface of record

Unchanged from v3.1.0:

```python
engine = BHypergraphEngine(vm1, vm2)   # VM handles accepted, now unused
res = engine.solve_and_verify(nodes, arcs, cost_model=0)
rank = engine.rank_open_frontier_bottlenecks(nodes, arcs, root_id)
```

`solve_and_verify` returns the same keys as v3.1.0 (`fuel_used`,
`cost_model`, `dist`, `parent_arc`, `max_target_cost`,
`cert_infinite_collapsed_to_finite`, `exact_Q_firewall_matched`), plus
one additive key, `finite_closure`. The module also imports standalone,
outside the suite (local `BHyperarcSpec` fallback, same
`INF_DIST = 1073741823` constant). Module: 19,615 B,
sha256 `51e2e9a357e524375ea3546a4d55cb0e21bae3e298a08c2c38486d3e11bf3d34`.

## The dendritic soma — stated plainly

The terms *soma*, *dendritic*, and *dendrite* appear nowhere in
Patrick's suite as delivered; the full tree was grepped. The component
that plays that role, by our identification (flagged as ours in the
package README), is the persistent Argon10 triage core,
`Argon10TriageEngine` in `argon10_triage_and_firewall.py` — the 16D
feature extraction integrated into a decision through the deterministic
Siegert spiking codebook (`spiking_margin_q16`,
`neural_mode = "deterministic_siegert_codebook"`, with the optional
PyTorch `Argon10ManifoldNetwork` path behind it). That component is
preserved exactly: the upgrade does not modify
`argon10_triage_and_firewall.py`, the Layer-1 module, the compiler, or
the firewall, and the call path is unchanged — GLOVE dispatch →
`Argon10TriageEngine` (untouched) and `BHypergraphEngine` → the
upgraded module (previously the fixed-layout Layer-2 WASM program).
Note, as the README records: in v3.1.0 the triage engine and the
hypergraph engine are siblings under the GLOVE dispatch — Argon10 does
not call the engine directly; the interface of record is the one the
GLOVE extension and Patrick's test 3 use, and that is the interface
preserved.

## Verification receipts (all on copies; evidence files in the package)

- Suite tests: Patrick's `tests/test_end_to_end_suite.py` — 7/7 passed
  on a pristine copy, and 7/7 passed on a copy with the engine swapped
  for the upgraded module.
- Cap-breaking tests: 10/10. Exhibits against his engine: on a
  5,000-node / 4,999-arc graph (weights to 70,000) the original engine
  raised AssertionError (Exact-Q SBT-Dijkstra firewall mismatch) —
  the fixed-layout WASM run corrupted; the upgraded module solved the
  same graph exactly (all 5,000 distances equal the closed form;
  target distance 294,987; ~0.1 s). On a single arc of weight 200,000,
  the original WASM computed 3,402 (= 10 + (200000 & 0xFFFF)) against
  its own reference 200,010 and raised AssertionError; the upgraded
  module returns the exact 200,010. Randomized cross-checks (300
  nodes / 900 arcs / weights to 10^6, both cost models) match an
  independent naive fixpoint exactly; a generator-supplied 1,200-node
  graph was materialized and solved exactly.
- Hodge scale: 6/6 on the real wp-hodge-conjecture reduction graph
  (442 nodes, 159 hyperedges, 249 closed, 92 frontier leaves): the
  finite-distance set is exactly the 249 closed nodes; discharging the
  root's recorded cheapest leaf set closes the root (distance 8) and
  all 23 recorded cheapest-chain nodes; the all-leaves-discharged run
  matches an independent naive fixpoint under both cost models;
  `rank_open_frontier_bottlenecks` ranks all 92 open leaves against
  the root in ~1.3 s.

## Package and landing

Package `argon10-hypergraph-upgrade-20261230` (README, the module,
both upgrade test files, the converted Hodge graph data, five evidence
files, PACKAGING-MANIFEST.json covering 10 files), landed Dec 30, 2026
in `labs/wst-lefttosolve-lab/distribution/`:

- `argon10-hypergraph-upgrade-20261230/` — unpacked package; every
  file verified against PACKAGING-MANIFEST.json server-side (10/10).
- `argon10-hypergraph-upgrade-20261230.tar.gz` — 23,639 B,
  sha256 `3ca9e0a6a49ea27437bb768bf37b8f592989a03d3222f8c63f0fec90d3fe3fee`.
- `argon10-hypergraph-upgrade-20261230.zip` — 29,171 B,
  sha256 `ab9ecede5968d070683269f402494e0b4982f70be46a70433ae4c5b698862585`.

Landing note: the first landing attempt was interrupted mid-transfer
(a dev_rpc "operation was not replayed" with verified non-execution,
then one host_command chunk whose confirmation was lost). On
reconciliation the target path was verified ABSENT on prod4 — the lost
chunk had not landed — and the transfer was redone clean by
chunked-append (750-byte raw groups, each base64-encoded separately),
with the landed archives sha-verified byte-for-byte before unpacking.

Provenance and licence: the suite, its interface, and its semantics are
Patrick Kelava's; the upgraded module's implementation is the WST
programme's, MIT.
