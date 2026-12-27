# Xavi Memory

`/var/www/xavi/wg-rnn/xavi-memory` is the canonical WG-RNN memory core.

It owns the witness-gated recurrent neural state, variable persistent memory records, recursive meta-object and temporal-hypergraph ingestion, autobiographical consolidation, retrieval, continual learning/distillation, checkpoint evaluation/promotion, reconsolidation, and memory-facing inference context.

The initial authoritative neural state dimension is 256 and is configurable. The previous fixed 32-D deterministic state and 64 x 32 slot bank are migration inputs only and are removed at hard cutover.

Xavi Runtime hosts and executes the memory authority under the existing single-writer lease. The Router is a consumer/provider of routing and outcome evidence; it does not own memory truth or graph state.

See `ARCHITECTURE.md`, `MIGRATION.md`, and `API.md`.
