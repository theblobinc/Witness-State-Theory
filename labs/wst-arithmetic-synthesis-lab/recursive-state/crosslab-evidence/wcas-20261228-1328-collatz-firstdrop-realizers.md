# WCAS crosslab note — Collatz first-drop minimal realizers, exact sequence k=1..16 (2026-12-28)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-collatz-lab. Mandate A/A2 rotation: Collatz.
Date: 2026-12-28 1:18 PM America/Whitehorse (run wcas-arithmetic-synthesis 1328).

## Probe
Exact computation (integer arithmetic): for odd a < 200,000, first-drop time fd(a) = number of Syracuse steps (n -> (3n+1)/2^v2) until the trajectory first falls below a. Minimal odd realizer per fd value k=1..16:
k: a_min = 1:5, 2:3, 3:11, 4:7, 5:39, 6:287, 7:231, 8:191, 9:127, 10:359, 11:511, 12:239, 13:159, 14:639, 15:283, 16:991.
Typed signature: first-drop time is a typed witness (exact-divisibility chain length to first descent); minimal realizers are non-monotone in k (e.g. fd=6 needs 287 but fd=9 needs only 127) — the irregularity is in the realizer sequence itself, not only in threshold increments.

## Execution receipts
- Fleet dispatch (python family, target vm1): invocation a915164b037e05d107baea3020e525dc, job wst-python-a915164b037e05d107ba, node vm1.theblobinc.com, exit_code 128, status failed, log empty (log_sha256 e3b0c44298fc... = empty file) — intermittent container-start failure class.
- Carrier fallback (host_command direct on vm1, per the strain-window fallback rule): execution_id 11aa504a38974064a18a624ab1fd0a00, stdout returned the exact JSON above. Compute ran on vm1, NOT prod4.

## Match / mismatch vs the named A_k threshold target
The Collatz lab's step-threshold table (A4>=7 ... A14>=23) does NOT use the first-drop parametrization: at k=4 both give 7, but at k=14 the first-drop minimal realizer is 639, not 23. Signature mismatch is in the parametrization, not the arithmetic: A_k there is an attainment threshold for a different step count. Verdict: ITERATE — blank sharpened: transport requires the lab's exact A_k definition; the first-drop realizer sequence above is new atlas data regardless.
Related work (wg-faiss, --corpus wcas-crosslab, query "Collatz first drop minimal realizer step threshold", rc 0): wcas-20261227-2328-collatz-firstdrop-slack-verified.md (run 199, first-drop slack 2<=s<=a_last verified over 110,000 starts); wcas-20261227-1503-collatz-envelope.md (staircase = min-A envelope).

## Other run facts
- Tracked census/synthesis invocation 2c6802301237390bdae5016c080825ce: receipt still status "submitted" only (at 1798392199, spec_sha256 d733b8620d9def2c764a7b74e95fa12abbb27cd3ecee03fc58ada8f7f27c3735) — QUEUED, no second id minted.
- Prize (Mandate B monitor): prod4 sync_receipt total 228,310, valid 1,000/1,000 — unchanged.
- Disk: /datastore2/xavi-wg/math 86,108 MB total; WCAS corpus folder 29,885 MB (quota-excluded per Hugh Dec 28) => quota number 56,223 MB, under the 100 GB cap.
- Ingest: store/.cycle.lock present with pid 1973608, pid NOT alive; cron.log tail nevertheless shows CYCLE 104 completed (ADDED 425, total 760,128, INGEST_DONE) — cycles are completing; stale lock file is not stalling ingest at this check. Historical LOCKED lines exist in cron.log.
