# Prooffinder — standalone distribution

A standalone copy of the WST prooffinder: the engine that classifies
and ranks the open frontier of the Open Math Agents
`wp-hodge-conjecture` reduction tree, names the cheapest exact probe
or draft strategy for every frontier leaf, tracks the shared
obstructions between leaves, and defines the evidence bar a proof
must meet to be committed into the tree.

Built by Us (the WST programme, TBI Contracting Inc.) in the
wst-lefttosolve-lab, Dec 30, 2026. MIT-licensed; see `LICENSE`.

## What this bundle is — and is not

**This bundle is a snapshot copy for external deployment.** It was
packaged so that Patrick Kelava can run the prooffinder on his own
infrastructure — in the first instance a VPS-class machine, with his
orchestrator driving it as a compute worker (see `ORCHESTRATOR.md`)
— and help work the frontier from his side.

**The canonical prooffinder is not this copy.** The canonical engine
and the proof-commit pipeline live in the lab tree
(`labs/wst-lefttosolve-lab/` in the Witness-State-Theory repository),
and Us's proof work continues there unchanged. Anything produced
with this bundle — a discharged leaf, a probe result, a candidate
proof — returns to the tree as a proof-commit *candidate* and is
only landed by the tree-side commit pipeline after the candidate's
whole dependency cascade is verified against the commit bar (fleet
compile rc 0, axiom audit over the standard axioms only, sorryAx
absent, for Lean; a passed exact-recomputation receipt for probes).
A commit made anywhere else is not a commit in the tree's sense.

## Contents

- `prooffinder/` — the engine itself, copied from the lab tree at
  packaging time: `classifier.py` (classifies every frontier leaf
  from its ledger class, statement shape, and graph position),
  `probe_queue.py` (the ranked queue with per-leaf leverage),
  `commit.py` (the proof-commit pipeline; dry-run by default, and
  the definition of the evidence bar), `run_prooffinder.py` (the
  engine driver), `README.md` (the engine's own notes).
- `reduction_graph/` — the scaffold the engine stands on: graph
  builder, the cheapest-closure Dijkstra layer over the AND-OR
  hypergraph, and its driver.
- `data/` — the bundled inputs: the reduction graph
  (`REDUCTION-GRAPH-20261230.json`, 442 nodes, 159 hyperedges), the
  frontier leaf ledger (`REMAINING-20261230.md`, 92 leaves), the R3
  shared-dependency analysis (`R3-SHARED-DEPENDENCIES-20261231.json`),
  and the engine's reference queue output
  (`PROOFFINDER-QUEUE-20261231.json`) for install verification.
- `run_prooffinder.py` — top-level driver pre-wired to the bundled
  data.
- `verify_install.py` — one-command install self-check.
- `worker.py` — the orchestrator worker entry point.
- `ORCHESTRATOR.md` — the integration contract for driving this
  bundle from an external orchestrator and returning results as
  proof-commit candidates.
- `wasm/` — a WebAssembly build of the engine's computational core
  (closure fixpoint, cheapest closing sets, leverage ranking) in
  Rust, with a Node.js runner and a diff test against the Python
  engine's recorded outputs.
- `install.sh` — the deployment script described below.
- `PACKAGING-MANIFEST.json` — every file copied from the lab tree at
  packaging time, with sizes and sha256 hashes.

## Install and run

Nothing to install beyond Python 3 (standard library only):

```sh
python3 verify_install.py                 # confirm the install
python3 run_prooffinder.py --out-dir out  # regenerate the queue
python3 worker.py --job job.json --out result.json
```

`verify_install.py` asserts the known-good headline numbers for the
bundled graph — 442 nodes, 249 closed by the fixpoint, 92 frontier
leaves split R1 26 / R2 38 / R3 28, cheapest root-closure costs of
1 (R1), 2 (R2), and 1 (R3), the classification counts (9
exact-probe-definable, 1 Lean-draftable, 24 core-bound, 46
shell-internal, 12 unclassified), and the shared obstruction
R3.H2.R1.H3 lying on 22 of the 28 R3 chains — and compares the
regenerated queue against the bundled reference value-for-value.

## Deployment

The planned deployment host is a fresh Linux KubeVirt VM on the WST
cluster intranet (10.77.0.x). A deployment needs:

- **Python 3** (3.8 or newer) for the standalone engine and worker;
- **Node.js** (any current LTS) only if the WASM runner is used;
- **disk** for the bundle itself — a few megabytes, data included;
- **no network service**: the worker is a command-line program. The
  orchestrator reaches it over the intranet by invoking it (remote
  command, shared folder, or a wrapper of the orchestrator's own
  choosing); the contracts in `ORCHESTRATOR.md` are
  transport-agnostic.
- **Rust with the wasm32-unknown-unknown target** only to *rebuild*
  the WASM module (`wasm/build.sh`); the prebuilt
  `wasm/prooffinder_core.wasm` ships in the bundle.

Deploy with:

```sh
./install.sh /opt/prooffinder-standalone
```

which copies the bundle to the target directory, checks the
runtimes, runs the install self-check in place, and prints the
worker invocation. The VPS step, once a host is provisioned, is
exactly this copy-and-run.

## WebAssembly artifacts

Two WebAssembly routes were attempted for this bundle. One landed;
one did not, and the failure is recorded here rather than smoothed
over.

**The native port — `wasm/prooffinder_core.wasm`** (the headline
WASM deliverable). A hand-written Rust implementation of the
engine's computational core (closure fixpoint, cheapest closing
sets, leverage ranking), with no external crates, no node cap (all
sets are input-sized bitsets), no caller-asserted triage (every
verdict is computed from the graph data), and exact integer
arithmetic throughout. Size 165,231 bytes, sha256
`f3c3b91fcb248113d1f6d083745d62a34414b1c11371a7ceeb0ac20dd8f9cce8`.
It passed a 23-check diff test against the Python engine on prod3:
every compared output matched. Run it with the Node.js runner in
`wasm/runner.mjs` (payload in as JSON, results out as JSON), or
rebuild it from `wasm/src/lib.rs` with `wasm/build.sh`. Its own
notes are in `wasm/README.md`.

**The container conversion — attempted, not landed.** The genuine
Python engine and its bundled data were packaged as a container
image (python:3.12-slim; the image builds and its in-container
self-check passes) and a conversion with container2wasm v0.8.5 was
attempted on vm1. Both conversion attempts failed with exit code
125: the podman/buildah builder rejected a step of container2wasm's
internal build — `COPY --link --from=assets-base /assets /` — with
the error `COPY only supports the --chmod=<permissions>
--chown=<uid:gid> and the --from=<image|stage> flags`. The driver's
fallback attempt with container2wasm's `--legacy` flag reached the
same step and failed with the same error, so no
`prooffinder-engine.wasm` exists and none is claimed. The full
record (driver-2 STATUS2.json and logs) is summarized in the lab's
STATE supplement for this bundle
(STATE-SUPPLEMENT-20261231-PROOFFINDER-STANDALONE.md in
labs/wst-lefttosolve-lab/). The native port above is therefore the
bundle's WASM deliverable; the Python package itself also runs
anywhere Python 3 does, which remains the simplest way to run the
genuine engine.

## Honesty rules

These rules are part of the engine, and they travel with this copy:

- A proof commit is a qualified artifact for one named node, never
  a claim that the Millennium problem is solved. Completing the
  tree would require discharging the core-bound leaves, which
  encode the conjecture's own content; the engine's contribution is
  to clear everything around the core that can be cleared exactly,
  keep the core precisely identified, and land every genuine
  discharge with its receipts.
- A cheapest closing set of size one is a fact about the shape of
  the graph, not about difficulty: the single leaf in such a set is
  the self-similar core hypothesis that carries its route's whole
  remaining difficulty.
- Classifications, rankings, and leverage are mechanical facts about
  ledger classes, statement shapes, and graph positions. A
  classification is not a proof, a disproof, or an absolute
  difficulty measure.
- Finite examples and searches never establish a universal
  assertion; computational evidence is labelled as computational
  evidence, never as proof.

## Provenance

Packaged Dec 30, 2026 from `labs/wst-lefttosolve-lab/` in the
Witness-State-Theory tree (github.com/theblobinc/Witness-State-Theory,
synced by the peer sessions' lane). The engine and scaffold are Us's
work under MIT. The reduction graph and ledger derive from the Open
Math Agents tree (Apache-2.0) at the imported HEAD recorded in the
graph file itself; upstream material keeps its own terms and
attribution.
