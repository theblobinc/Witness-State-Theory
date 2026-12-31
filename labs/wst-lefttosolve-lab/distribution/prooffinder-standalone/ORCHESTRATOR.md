# Driving the standalone prooffinder from an external orchestrator

The standalone prooffinder is built to be driven as a compute worker
by an external orchestrator — for example the orchestrator Patrick
Kelava runs against his WASM/GLOVE stack — while the canonical
engine, the proof work, and the commit pipeline stay in the WST lab
tree on the WST cluster. This document is the integration contract.

## Roles

- **The orchestrator** decides what to work on and where: it hands
  the worker jobs (a single leaf, or a slice of the ranked queue)
  and receives back the engine's records for those leaves.
- **The worker** (`worker.py`, or the WASM core for the pure graph
  computations) is a stateless command-line program. It holds no
  credentials, opens no listening service, and writes nothing except
  the result file it is asked for. On the planned deployment (a
  KubeVirt VM on the WST cluster intranet, 10.77.0.x) the
  orchestrator reaches the worker over the intranet — by remote
  command execution, a shared folder, or a thin wrapper of the
  orchestrator's own choosing; the contract below is
  transport-agnostic.
- **The lab tree** is where discharges land. Nothing the worker or
  the orchestrator produces is a commit in its own right: external
  results return to the tree as proof-commit *candidates* and pass
  through the tree-side commit pipeline and its bar, unchanged.

## Input contract

A job is a JSON object:

```json
{
  "job_id": "<opaque id chosen by the orchestrator>",
  "kind": "leaf",
  "leaf": "wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1"
}
```

or, to pull a ranked slice of the frontier queue:

```json
{
  "job_id": "<opaque id>",
  "kind": "queue-slice",
  "offset": 0,
  "limit": 25
}
```

Optional fields `graph`, `ledger`, and `r3_shared` override the
bundled data paths (used when the tree publishes a refreshed graph).
Invoke as:

```sh
python3 worker.py --job job.json --out result.json
```

## Output contract

The result file echoes `job_id` and carries `records`: prooffinder
queue records in exactly the shape the engine writes into
`PROOFFINDER-QUEUE-*.json`. Each leaf record has the fields `kind`
("leaf"), `leaf` (full node name), `route` (R1 / R2 / R3),
`classification` (one of EXACT-PROBE-DEFINABLE, LEAN-DRAFTABLE,
CORE-BOUND, SHELL-INTERNAL, UNCLASSIFIED), `ledger_class`,
`named_probe_or_strategy` (the finite exact probe or draft strategy
the engine names for that leaf), `estimated_cost_class`, `leverage`
(a score with the graph facts behind it), and `character`. For a
`leaf` job the full classification record is included as
`classification_record`. The result also carries
`shared_obstruction`: the R3.H2.R1.H3 node, flagged as the
highest-leverage shared obstruction (22 of the 28 R3 chains), so an
orchestrator scheduling across the frontier can see the shared
structure instead of treating the leaves as independent.

For the pure graph computations (closure, cheapest closing sets,
leverage ranking) the WASM core in `wasm/` offers the same answers
behind a payload-in / JSON-out module; see `wasm/README.md`.

## How results come back: proof-commit candidates

When work driven through this bundle discharges a leaf — a Lean
proof, or a finite exact probe with a passed recomputation — the
artifact and its evidence return to the lab tree as a *candidate*
for the tree-side commit pipeline (`commit.py` in the tree). The
candidate package is:

- the artifact file itself (the Lean module, or the probe script
  plus its output), and
- an evidence receipt JSON. For Lean: `compile_rc` (must be 0 on
  the fleet toolchain), `axioms` (the axiom audit list; only
  `propext`, `Classical.choice`, `Quot.sound` are standard),
  `sorryAx` recorded absent, and `receipt_ids`. For a probe:
  `exact_recomputation_passed: true` and `receipt_ids`.

The tree-side pipeline then verifies the candidate's whole
dependency cascade — every proof the candidate's chain rests on —
before anything lands under `challenges/hodge/proof-commits/`. A
candidate that does not meet the bar is refused with the reasons
recorded; there is no other route into the tree, and a commit made
anywhere else is not a commit in the tree's sense at all.

## Honesty rules (binding on every participant)

- A proof commit is a qualified artifact for one named node, never
  a claim that the Millennium problem is solved.
- A cheapest closing set of size one is a fact about the shape of
  the graph, not about difficulty: the single leaf in such a set is
  the self-similar core hypothesis carrying its route's remaining
  content.
- Classifications and leverage are mechanical facts about ledger
  classes, statement shapes, and graph positions — not proofs,
  disproofs, or absolute difficulty measures.
