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
the result file is the whole reply. Exit code 0 means the job was served;
exit code 4 means the job was malformed or named a leaf that is not in
the frontier queue — in both cases the result file is still written and
carries an `"error"` field saying what was wrong.

## Job contract (input)

A job is one JSON object. Two kinds are served:

A single leaf:

```json
{
  "job_id": "any-opaque-id",
  "kind": "leaf",
  "leaf": "wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R2.H2"
}
```

A slice of the ranked probe queue:

```json
{"job_id": "any-opaque-id", "kind": "queue-slice", "offset": 0, "limit": 25}
```

The graph data is the bundle's own `data/` directory by default; a job
may override it with `"graph"`, `"ledger"` and `"r3_shared"` entries
pointing at replacement data files in the same formats.

## Result contract (output)

The result file is a JSON object with `"kind":
"prooffinder-worker-result"`, the `"job_id"` echoed back,
`"engine_problem": "wp-hodge-conjecture"`, the engine's
`"shared_obstruction"` block, a `"note"` restating that worker records
are not discharges, and `"records"`: the prooffinder queue records for
the requested leaves, in exactly the record shape the engine writes into
its queue output — `kind`, `leaf`, `route`, `classification`,
`ledger_class`, `named_probe_or_strategy`, `estimated_cost_class`,
`leverage`, `character`. For a `"leaf"` job the result also carries the
leaf's full `"classification_record"`. For a `"queue-slice"` job it
carries `"queue_total"` alongside the sliced records.

These records are work orders, not verdicts: they say what would decide
each leaf and what evidence a decision requires. The verdicts themselves
are produced by doing the work — a Lean compile with its axiom audit, or
an exact-arithmetic probe with its recomputation receipt.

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
negative probe decision is a refutation of the statement as stated; it
is recorded as a refutation, never committed as a proof.
