# Revocation boundary — xavi-memory

Status: verified against the upstream tree on 2026-12-20 (PCT) by
`tests/test_revocation_boundary_v1.py`. This document states what a
source revocation does and does not do today. It exists because the
Novelty Review (2026-12-19, section 2/4) found the boundary
undocumented: removing a vector hit and removing a source's influence
are different operations, and only the first is implemented.

A revocation here is a trust transition on one record —
`reject()` / `quarantine()` (and symmetrically `promote()`) in
`memory_core.py` (`_set_trust`, ~line 1192), executed as an
authority-witnessed commit.

## What a revocation DOES change

- The record's `trust_status` in the authoritative store
  (`finalize_trust_commit`), and the `trust_status` in the record's
  vector-index payload (a fresh `vector_store.upsert`).
- The ledger: a new state receipt and commit naming the operation
  (`memory.reject` / `memory.quarantine`), the record and the reason.
  Because the receipt payload names the operation, the receipt-level
  `state_digest` changes.
- Store-level record listing can filter on the new status
  (`inspect_records(trust_status=...)` → `storage.records`).

## What a revocation does NOT change

1. **Retrieval.** `retrieve()` (~line 1038) applies no `trust_status`
   filter anywhere in its vector-search, hydration, lexical-scoring or
   ranking path. A rejected or quarantined record still surfaces in
   results (carrying its new status) whenever its content matches.
   Revocation is not retrieval exclusion.
2. **Graph descendants.** The trust commit carries the existing
   `graph_root_digest` verbatim. Records stepped after the revoked one
   — chained on the state and graph it contributed to — are not
   re-evaluated, demoted or removed.
3. **Committed hidden state.** The transition loads the current
   `state_vector`, verifies the live runtime state matches it, and
   commits the SAME vector; it then asserts the runtime state digest
   is unchanged ("trust-only transition mutated recurrent runtime
   state" is a hard error). A revoked source's influence on an
   already-committed hidden state is therefore NOT removed. There is
   currently no replay/rollback operation that rebuilds state from a
   checkpoint predating a source.
4. **Next checkpoint.** `checkpoint_digest` is the model-parameter
   digest (`_checkpoint_digest`, ~line 600); a trust transition does
   not touch parameters, and it consumes no step (`step_count` is
   carried over unchanged), so the next ordinary step checkpoints
   exactly as it would have without the revocation.

## Consequence for claims

Revocation in xavi-memory is a record-governance operation, not an
unlearning operation. Any claim about the system must be narrowed
accordingly: the transition protocol controls admission, promotion
and training eligibility; it does not erase a revoked source's
contribution to recurrent state, graph descendants, retrieval
results, or future checkpoints derived from that state.
