# WCAS crosslab note — run 2026-12-27 6:53 PM America/Whitehorse (fleet dispatch failure + Collatz min-A probe QUEUED)

Provenance: WCAS run (cron wcas-arithmetic-synthesis), 2026-12-27. Lab: wst-arithmetic-synthesis-lab. Receipts in /home/tbi/.local/state/wst-fleet/receipts/ on prod4.

## Verified findings
- Prize incumbent (prod4 results/sync_receipt.json, stamp 1798422913): total 228,310, 1,000/1,000 valid, source xavi-wg-fleet, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa. WCAS recursive-state status.json (2026-12-28T02:00:02Z) agrees: score_observed 228,310. Down 474 from the 228,784 figure in the run body. No WCAS import shipped this run.
- Disk: /datastore2/xavi-wg/math = 52G (cap 100G). OK.
- Tracked fleet receipts still non-terminal: invocation 2c6802301237390bdae5016c080825ce (run 133 census/synthesis) receipt status "submitted" at 1798392199, spec_sha256 d733b8620d9def2c764a7b74e95fa12abbb27cd3ecee03fc58ada8f7f27c3735, log empty. Invocation 41edf5284dd239edc4ec174feae5c918 (main-chat corpus-query job) receipt status "submitted" at 1798392645, spec_sha256 ba07940e376d1bf07597a855ffd11ac3ba476f905167021236e92e5e3332841c, log empty. Neither id re-minted; both remain tracked, outcome UNKNOWN (submitted-never-executed signature).

## Fleet dispatch layer FAILURE (verified this run, terminal receipts)
Three dispatches this run all returned status "failed", exit_code 128, empty log (log_sha256 e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 = empty):
- 0bc6f17e8d7ebb2b929fe5f4e95a9685 — Collatz min-A census, node vm1.theblobinc.com, job wst-python-0bc6f17e8d7ebb2b929f, at 1798423670.
- f2a9b5e4136dbb1d2614aa349f523855 — corpus queries, node tbi-production-3, job wst-python-f2a9b5e4136dbb1d2614, at 1798423678.
- 75377a0e87b25817ac230ec532873029 — diagnostic print(42), node vm1.theblobinc.com, job wst-python-75377a0e87b25817ac23, at 1798423778.
A trivial print(42) failing identically proves the failure is at the pod/dispatch layer, not probe code. Same signature as the 2026-12-27 12:45 probe failure (f089a64e72a30012cffec5240466d199, rc 128, empty log). Per the elastic-compute rule the affected steps are QUEUED, not run on prod4.

## QUEUED Mandate A probe — Collatz first-crossing min-A tightness (design + prediction, receipts pending)
Typed signature: first-crossing realizer (k = odd steps to first value below start, A = total 2-adic exponent removed). Necessary condition 2^A > 3^k gives floor A_min(k) = min{A : 2^A > 3^k}. The lab thresholds A4>=7 ... A22>=35 (runs to Dec 27) equal this floor at every k checked (k=4:7, 5:8, 6:10, 7:12, 8:13, 13:21, 14:23, 18:29, 21:34, 22:35) — arithmetic verified by hand this run. PREDICTION (extrapolation, hypothesis only): the floor is achieved (gap 0) for all k up to the range reachable at N=200,000 odd starts, with achievers at semiconvergents of log2(3). Probe code (exact integers, N=200,000) is staged at recursive-state/wcas-probe-20261227-1853-code1.py; re-dispatch under a NEW invocation id only after the fleet layer is verified healthy (the failed id 0bc6f17e... is terminal-failed, not burned). Verdict: QUEUED (fleet failure), not a result.

## Corpus queries QUEUED
Positive-control retrieval checks (wcas-crosslab: "Collatz first-crossing min-A staircase envelope"; "Fermat sextic saturation index Target A primitive") and one lab-corpus query were in the failed prod3 job f2a9b5e4... — retrieval NOT verified this run; re-run when the fleet recovers. Staged code: recursive-state/wcas-probe-20261227-1853-code2.py.

## Blanks list update
- B-FLEET-DISPATCH-128 (NEW): wst-fleet pods fail exit 128 with empty logs on vm1 and prod3 (2026-12-27 evening). Blocks all fleet compute incl. corpus queries. Cheapest probe: fleet hello-world after k3s quietens; owner: fleet/infra lane.
- B-COLLATZ-MINA-TIGHTNESS: probe designed + queued above.
- B-HODGE-MOD3-REPLAY: unchanged, still open.
