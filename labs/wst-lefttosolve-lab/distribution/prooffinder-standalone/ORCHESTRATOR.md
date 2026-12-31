# Driving the standalone prooffinder as a compute worker

This document is the integration contract between an external orchestrator
and the standalone prooffinder bundle. It describes the job and result
shapes only; transport is the hosting side's choice (the bundle ships a
command-line worker, not a network service).

## The worker entry point

```
python3 worker.py --job job.json --out result.json
```

`worker.py` lives at the bundle root and uses only the bundled engine and
data. It is stateless: every job carries everything the worker needs, and
the result file is the whole reply.

## Job contract (input)

A job is one JSON object:

```json
{"leaf": "wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R2.H2"}
```

or a queue slice:

```json
{"leaves": ["wp-hodge-conjecture...", "wp-hodge-conjecture..."]}
```

or a slice of the ranked queue by position:

```json
{"queue_offset": 0, "queue_count": 3}
```

The graph data is the bundle's own `data/` directory by default; a job may
override it with `"graph_path"`, `"ledger_path"` and `"r3_path"` entries
pointing at replacement data files in the same formats.

## Result contract (output)

For each requested leaf the worker emits the prooffinder's own queue
record, unchanged in shape: the leaf name, its classification (one of
EXACT-PROBE-DEFINABLE, LEAN-DRAFTABLE, CORE-BOUND, SHELL-INTERNAL,
UNCLASSIFIED), its route (R1, R2 or R3), its dependency chain from the
route hypothesis down to the leaf, its closing set, the probe or action
the classification calls for, and the statement summary taken from the
ledger. The result file is a JSON object `{"results": [...]}` with one
record per requested leaf, in request order. Leaves the engine does not
know produce a record with `"error": "unknown leaf"` rather than a
failure of the whole job.

These records are work orders, not verdicts: they say what would decide
each leaf and what evidence a decision requires. The verdicts themselves
are produced by doing the work — a fleet-Lean compile with its axiom
audit, or an exact-arithmetic probe with its recomputation receipt.

## How results come back: proof-commit candidates

Work produced externally returns to the lab as proof-commit *candidates*,
never as commits. A candidate is the artifact (a Lean proof file, or a
probe script plus its output) together with an evidence record. Admission
is decided on our side by the tree-side commit pipeline
(`prooffinder/commit.py` in the canonical tree), whose bar is unchanged
by where the work was done:

- the leaf's whole dependency chain is verified in cascade order before
  the commit is admitted (every Lean proof in the chain compiled with
  rc 0, axiom-audited, sorryAx absent; every probe-decided dependency
  carrying its exact-recomputation receipt);
- Lean evidence: compile rc 0, axioms within the standard set
  (propext, Classical.choice, Quot.sound), sorryAx absent;
- probe evidence: a passed exact-recomputation receipt;
- the commit manifest records the full dependency graph with the
  per-dependency verification status, and a failed dependency holds the
  commit and is named.

A candidate that does not clear the bar is refused with its reasons. A
negative probe decision is a refutation of the statement as stated; it is
recorded as a refutation, never committed as a proof.
