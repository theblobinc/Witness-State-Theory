# Xavi Memory architecture

## Boundary

Xavi Memory is the WG-RNN memory authority. It owns recurrent neural state, witnessed memory records, recursive meta-objects, temporal heterogeneous hypergraph state, retrieval, autobiographical consolidation, continual training/distillation, checkpoint evaluation/promotion, reconsolidation, prediction state, and memory-facing inference context.

Xavi Runtime owns process lifecycle, HTTP/MCP hosting, service integration, execution, and the authority-lease transport. The Router owns model/service/node/resource routing, placement, expert fanout, and route-outcome telemetry. Router outcomes may become witnessed learning evidence; routing decisions never become truth merely because they occurred.

## Recurrent neural memory

The previous fixed 32-D deterministic state and fixed 64 x 32 slot bank are not part of the target architecture. They are migration inputs only and are removed at hard cutover.

The authoritative recurrent state starts at 256 dimensions and is configurable. The transition kernel is the learned gated recurrent WG-RNN cell with modality adapters. Authority comes from the witness/lease/checkpoint protocol, not from deterministic arithmetic.

Persistent memory is not a fixed slot bank. Xavi Memory stores variable witnessed memory records with stable one-origin record IDs. A record may contain:

- recurrent/vector representation;
- recursive meta-object or temporal-hypergraph fragment;
- source and model provenance;
- temporal and spatial support;
- confidence, uncertainty, epistemic state, and evidence quality;
- witness/checkpoint digests;
- candidate/promoted/rejected/quarantined state;
- links to autobiographical episodes, motifs, predictions, outcomes, and reconsolidations.

The recurrent vector is active context. It is not the storage-capacity ceiling.

## Graph-native memory

Meta-object ingestion is part of Xavi Memory itself. The canonical graph modules are `meta_objects`, `meta_ingest`, `meta_graph`, and `temporal_hypergraph`. Perception and expert services emit provenance-bearing observations; Xavi Memory normalizes them, writes immutable graph evidence, relates them to prior memory, updates recurrent context through a witnessed transition, and preserves disagreement rather than silently collapsing evidence.

## Training and checkpoint authority

Training never edits an authoritative checkpoint in place. Distillation and continual learning produce candidate checkpoints. Candidate checkpoints are evaluated against witnessed replay, chronological holdouts, retrieval/motif behavior, calibration, graph consistency, and required independent gates. A passing candidate is promoted as a whole checkpoint under the same single-writer authority lease used for state commits.

## Hard-cut migration rule

There is no permanent compatibility or legacy memory lane. Migration may read the previous state/ledger once to reconstruct the new neural state and witnessed records. After the cutover marker is committed, old recurrent-state schemas are rejected and old memory implementations are removed from runtime ownership.

## One authority

Exactly one Xavi Memory authority may commit permanent recurrent or graph-linked memory state. Other nodes may compute observations, candidate graph fragments, training samples, checkpoint candidates, and proposed transitions, but they cannot advance the authoritative state lineage without the active lease and witnessed commit protocol.
