# STATE LEDGER SUPPLEMENT — 2026-12-30 21:59 America/Whitehorse — STEP 1143 CUSTODY RECONCILIATION

Work_id: proj-step1143-custody-20261230. Read-only investigation under the ORIGINAL invocation identities. Nothing was resubmitted, created, cancelled or deleted; step 1144 was NOT dispatched and its persisted fleet ids remain unused. The ladder stays held at extension 302.

## Custody verdicts — BOTH LEGS: LOST

- prod3 leg: invocation a6bcaee2ff2b0c45fe8bb83e804e6665, job wst-python-a6bcaee2ff2b0c45fe8b.
- vm1 leg: invocation 292bd3ee0631e43a605468158436af4b, job wst-python-292bd3ee0631e43a6054.

Evidence (full record: results/step1143_custody.json):

1. Both fleet receipts still hold only the initial 'submitted' record (230 bytes each, written Dec 30, 2026, 9:44 PM): no exit code, no node, no log sha, and no .log artefact exists in the receipt directory.
2. A 'submitted' receipt is written only after the dispatcher read the Job back from the cluster API with a matching spec annotation (k3s_dispatch.py lines 88-94), so both Jobs WERE created and confirmed at dispatch. They were not 'never started'.
3. Both Jobs are now NotFound in namespace wst-fleet and no pods exist for either job name, while the same kubectl view lists 12 other fleet jobs aged 2-84 minutes. The Jobs and pods were deleted after creation.
4. The only writer of terminal receipts is the dispatcher's polling submit() process; if it dies mid-poll the receipt stays 'submitted' permanently. The synchronous submission path stamps ttlSecondsAfterFinished=180 onto the Job (line 85; detached default is 86400), so a finished Job is TTL-deleted 180 seconds after finishing, pods and pod logs included. This mechanism fits every observation; a manual/external deletion cannot be excluded from the surviving surfaces, but no other deleter exists in the dispatcher code.
5. Consequence: step 1143's exit codes, logs and output values are UNRECOVERABLE. Cross-node verification of extension 302 cannot complete from these legs; the locally verified OBJAD1143 values remain local-only evidence.

## Dispatcher diag RC 2 — explained

k3s_dispatch.py main() maps any exception to exit code 2 ('fleet error: ...' on stderr). A re-entry against an invocation whose prior receipt exists but whose Job is absent raises, deterministically, RuntimeError at line 82: 'prior job identity exists but Job is absent; reconcile, do not replay'. That is the code path matching the observed state and it recurs on every re-entry, which is why both watchdog diag calls returned RC 2 on both runs. Attribution is by code-path elimination: the diag stderr itself was not retained in the watchdog records, the command-history surface could not be read (approval_request_expired), and the backend jobs.* tools sit outside this client's allowlist (noted as an allowlist gap, not a block). kubectl events for the namespace returned empty.

## Guidance for the next watchdog run

- Treat both legs as terminally LOST under their original ids: never resubmit them, and do not re-enter the dispatcher for these ids (it can only raise the line-82 error).
- Whether extension 302 is re-run under NEW invocation ids or the local result is accepted is a lab-direction decision (main chat / Hugh), not a watchdog act.
- Process lesson for future steps: terminal receipts must be collected by the same dispatcher process that submitted, or submissions should use the detached path (86400s TTL) so a later poll can still find the Job; a synchronous submission whose poller dies loses the Job to the 180s TTL and its outputs with it.

Verdict: EXTENDING (custody reconciled; no node Realized; step 1143 remains unverified cross-node and its legs are closed as LOST, not left ambiguous).
