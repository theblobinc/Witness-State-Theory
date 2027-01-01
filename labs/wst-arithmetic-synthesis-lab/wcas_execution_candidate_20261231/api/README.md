# WCAS work-order contract candidate (not deployed)

This module is the admission/receipt-validation seam for the existing WCAS
orchestrator. It has no worker, dispatch loop, job registry, shell endpoint,
persistent queue, or credentials. The tests use a memory model only.

1. In the authenticated request handler, call `decode_wire` on the size-bounded
   request and pass the server-derived stable principal to `admit`. Apply
   authorization, quota and rate limits before the queue operation. Do not let
   the caller select a principal or install an instrument.
2. Load a server-owned instrument registry. Bind each instrument's payload
   schema, approved immutable provenance and verifier version, sandbox class,
   backend, qualification state, validators, and verdict functions. No raw
   command strings or external desk mutations may be implied by a generic
   registration. Explicit standing authorizations still govern side effects.
3. Bind ExistingQueue.get and put_if_absent to the existing durable
   orchestrator task queue's immutable reservation/unique key transaction.
   The transaction must also make the task runnable exactly once, unless a
   separately reconciled outbox is already standard. Scope access to the
   authenticated principal. A retry returns the original receipt path and
   hash, not a second execution. Same work_id with changed intent is a
   conflict. Registry withdrawals should block execution of queued work;
   an acknowledgement of an existing work item is not permission to run it.
4. Existing workers submit bound results through the orchestrator. Verify
   the result against the active lease/attempt and authenticated backend,
   immutable order and actual stored output bytes. Commit terminal status
   and verdict using existing lease/CAS completion; never allow a stale
   attempt to overwrite a newer attempt. Call `reflect` before publication.
   A successful smoke test is only evidence, not promotion. Publish
   via existing coordination handoff from terminal receipt.
5. Placement names prod3/vm1 are symbolic; use existing fleet host mapping.
   Keep prod4 coordination-only. Enforce no-network/ephemeral behavior in
   actual fleet/runtime policies; the Python metadata check alone is not
   isolation. Instrument resource ceilings and cancellation belong to the
   registry and existing dispatcher. Verify output stream hash and enforce
   size bounds before loading it; this candidate works on already bounded bytes.
6. Receipt paths are generated relative logical keys, not host paths. Map
   them beneath a server-owned receipt store and use no-follow/atomic
   publication appropriate to that store. Do not accept a caller-supplied
   path or publish a success verdict from unverified worker data.
7. Production qualification remains pending: native queue adapter and
   transaction, authenticated route, registry contents, dispatch canary
   on prod3/vm1, receipt/coordination round trip, sandbox policy and
   crash/retry recovery. No existing backend was changed by this candidate.

Run `python -m unittest -v` in this directory. Standard-library Python.
