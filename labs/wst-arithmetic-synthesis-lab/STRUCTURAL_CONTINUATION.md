# WCAS structural continuation — 2026-12-24

## Shared index

The existing corpus-index ingestion driver now admits WCAS replay candidate motifs as
`wcas-motifs` in the same shared store. `prize-programs` remains verified winners only.
It validates the native SHA-256 text identity for each of the 40 manifest records;
one manifest witness = one index chunk. Subsequent exact-replay candidate Markdown
is ingested under the same candidate scope. Explicit scope added to existing
query_index.py. No additional searchable database. Generic lab scan skips the
duplicate witness Markdown sources.

Normal ingest prioritizes the candidate sources, and the narrow
`--wcas-motifs-only` invocation reuses its existing lock, projector, append
and report workflow with neural backfill deferred to the shared fleet. The
rootless xavi-wcas-motif-refresh.timer checks every five minutes. It never
clears a peer's lock, and the receipt at recursive-state/motif-index-receipt.json
requires all original manifest chunk IDs and recursive candidate documents
visible in the shared metadata. Candidate coverage of new docs is eventual.
No claims of neural embedding or index visibility without readback.

## Other MCP work observed

Active Muse session on same coordination project. Fleet drain wave3 completed
22,016 neural embeddings with zero failed batches; wave4 held the shared cycle
lock and a live process. Do not bypass it. Prize run751 measured 6,459/6,460
incumbent backward-slice pairs shared, across 20 puzzles; merely summing
independent costs is inappropriate. Its motif transfer v2 pilot saw 0 retrievals,
0 transplants and 0 savings; do not duplicate the donor-value experiment.
Collector sync receipt observed 229599 valid 1,000, later WCAS snapshot 229597.
Aggregate score movement is not solely attributable to WCAS; the shared lane
had 37 replay-candidate instructions saved over 48 completed jobs, 12 improving.

## Distinct follow-up lanes

Existing jobs preserved. Three new lanes added:
- egraph-wide: existing guarded extractor, windows 7–9 over full puzzle,
  bounded by 4096 candidate windows and per-lane 25s deadline. No repeat of
  the original short-width search.
- quotient: local residue arithmetic; simulation relation for +,-,*, exact /
  allowing all z satisfying b*z=a mod m, including non-units. Reachable sets
  monotonically grow; BFS exact within cap, conservative target-residue count
  on cap. Max with exact missing-target count; never sum, no pruning. Finite
  simulation smoke checked all operand pairs 1..24 for moduli 5,7,12. This
  diagnostic is likely weak, not a breakthrough.
- motif-orbit: retrieves exact candidate records from existing shared metadata,
  canonicalizes register-renaming shape, maps only known register identities,
  guards live inputs, exact bounded arithmetic, live-out and newly covered targets.
  Whole-program independent replay and Prize verifier before collector handoff.
  No index reader while peer lock held; defers until receipt exists. No new library.
  This is local pattern transfer, not Muse's global donor-value recipe. It can
  only propose; no authority from similarity or canonical shape alone.

Six lanes now share existing SQLite/WAL and collector-only promotion. No external
submission, no modification of incumbent, no pruning based on heuristic bounds.
Backups of the existing index driver and query CLI retained, named .pre-wcas-20261224.
