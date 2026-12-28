# WCAS crosslab note — 2026-12-28 3:48 PM America/Whitehorse (run wcas-20261228-1548)

## Mandate A probe — Collatz step-threshold signature (definition check)
- Probe (exact, prod3 tbi-production-3, host_command execution_id 5c12ae3319cd4c6bb4b7438de692b47a, rc 0): minimal starting n in [1,300000] whose Collatz trajectory has AT LEAST k odd steps, k=1..40.
- Result: A = {1:3, 2:3, 3:7, 4:7, 5:7, 6:9, 7:25, 8..40:27} — saturates at 27.
- Verdict: KILL for this naive at-least-k definition as a reproduction of the Collatz lab's step-threshold signature (A4>=7 ... A14>=23, irregular increments). Type/definition mismatch: at-least-k argmin collapses onto the single long-trajectory witness 27, whereas the lab's A_k is a per-k* exact-band argmin (minimal-A convergent class, cf. run 738). The mismatch names the missing witness: the lab's exact A_k band definition must be imported from the Collatz lab STATE before any threshold-structure probe is meaningful.
- Blank sharpened: B-COLLATZ-AK-DEFINITION — import exact per-k* argmin definition + (63,34) tight-class statement from wst-collatz-lab STATE; cheapest probe = recompute exact-band argmins to k=14 and compare increments.
- Corpus query attempted first (query_index.py --corpus wcas-crosslab, 'Collatz step threshold minimal A'): exit 2, CLI usage unverified — retrieval not established this run; recorded as a gap, not a no-hit.

## Mandate B monitoring
- Prize prod4 sync_receipt.json: total 228,310, valid 1000/1000, sha aa3cde6b..., stamp 1798498062 (advanced); fleet attempts node1 495,800 / node3 587,694 / node4 94,574, node4 errors 2. No collector movement, no import this run, nothing re-uploaded.
- Disk: /datastore2/xavi-wg/math = 86,252 MB — under the 100 GB cap, rising; corpus-folder split not returned by the du call this run (gap).
- WCAS STATE tail unchanged on the joint handoff: import-wcas-joint-600621b31f7ecb26.csv (8 rows, 10 saved) still collector_acceptance pending.
