# Prooffinder engine v1

The prooffinder is a streamlined proof-finding and proof-commit engine
for the Open Math Agents `wp-hodge-conjecture` reduction tree, built on
top of the reduction-graph scaffold in `src/reduction_graph/`. It was
built on Dec 30, 2026 at Patrick Kelava's request, relayed by Hugh
Armstrong: streamline the prooffinder and the proof upload, land proof
commits when the engine finds a proof, and aim the whole engine at
completion of the tree that carries the Millennium Hodge statement.

## What it does

- `classifier.py` classifies every one of the 92 frontier leaves by
  decidability: EXACT-PROBE-DEFINABLE (a finite exact probe can decide
  or discharge it; the probe is named), LEAN-DRAFTABLE (a self-contained
  Lean draft can be generated and sent to fleet qualification),
  CORE-BOUND (the leaf encodes its route's core difficulty), or
  SHELL-INTERNAL (decidable only by proof inside the shell's own
  analytic model). Leaves whose shape the data does not settle are
  UNCLASSIFIED, with the reason recorded. Every classification carries
  its evidence.
- `probe_queue.py` ranks the classified leaves into one work queue:
  exact probes first, then Lean drafts, then the rest, with leverage
  taken from the reduction graph and from the R3 shared-dependency
  analysis. The internal node `wp-hodge-conjecture.R3.H2.R1.H3`, which
  lies on 22 of the 28 R3 leaf chains, is flagged at the head of the
  queue as the highest-leverage shared obstruction in the frontier.
- `commit.py` is the proof-commit pipeline (the "proof upload"). It
  takes a proof artifact plus its qualification evidence and lands a
  proof commit in the tree only when the evidence meets the bar: for a
  Lean artifact, a fleet compile receipt with return code 0, an axiom
  audit over the standard axioms only, and sorryAx absent; for an
  exact-probe artifact, a passed exact-recomputation receipt. A commit
  lands the artifact and a `manifest.json` under
  `challenges/hodge/proof-commits/<leaf-name>/`, updates
  `proof-commits/INDEX.json`, and reports the new graph closure state.
  If the evidence does not meet the bar the commit is refused and the
  refusal is recorded with its reason. Dry-run is the default; a real
  commit requires `--commit`.
- `run_prooffinder.py` runs the classifier and the queue builder and
  writes `PROOFFINDER-QUEUE-<date>.json` and `.md` into
  `challenges/hodge/`.

## Honesty rules

- A proof commit is a qualified proof artifact with receipts for one
  named node. It is never a claim that the Millennium problem is
  solved.
- A graph closure set of size one is a fact about the shape of the
  graph, not about difficulty: the single leaf in such a set is the
  self-similar core hypothesis carrying the route's remaining content.
- A classification is a mechanical fact about ledger class, statement
  shape and graph position. It is not a proof, a disproof, or an
  absolute difficulty measure.
- Nothing unqualified is ever landed as a proof. Refusals are recorded,
  not routed around.

## How commits reach the wider tree

Commits land in the prod4 tree under `labs/wst-lefttosolve-lab/`. The
peer sessions' GitHub sync carries the tree from there; this engine
does not push to GitHub itself. That separation is deliberate: the
engine's job is to make every landed artifact qualified and
receipt-backed, so that whatever the sync carries is exactly what the
evidence supports.

## Run it

    python3 run_prooffinder.py \
      --ledger ../../challenges/hodge/REMAINING-20261230.md \
      --graph ../../challenges/hodge/REDUCTION-GRAPH-20261230.json \
      --r3-shared ../../challenges/hodge/R3-SHARED-DEPENDENCIES-20261231.json \
      --out-dir ../../challenges/hodge --date-tag 20261231
