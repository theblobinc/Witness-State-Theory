import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
if b"Run 749" in st:
    print("ALREADY_PRESENT", len(st)); raise SystemExit(0)
entry = """

## Run 749 - 2026-12-27 ~1:08 PM America/Whitehorse (prefix-43 / step-21 / SGR-margin dispatched in parallel on vm1; all three UNKNOWN - fleet create/status-query fault; same-id recovery queued for next run)

- DISPATCH (driver749, staging749 on prod4, all four staging files sha-verified before launch): three independent lines dispatched in parallel via the k3s fleet dispatcher, target vm1, python family - prefix43 inv 854b352febdfb84cc27fb77cf0cc072f, step21 inv 2e0086ad91501a9a13c8ce26b6712258, sgr749 inv 4e39e3070c154819aab07e8e3a33aaa2. All three returned rc 2, stderr "fleet error: job create unconfirmed; reconcile same invocation ID".
- SAME-ID RECOVERY (driver749b, same run, NO new ids minted): re-query of the same three ids returned rc 2 for all, stderr "fleet error: status query unconfirmed after bounded retry" - outcome UNKNOWN for all three operations.
- RECEIPT READ-BACK (light read on prod4): ~/.local/state/wst-fleet/receipts/ holds one receipt JSON per job (wst-python-854b352febdfb84cc27f, wst-python-2e0086ad91501a9a13c8, wst-python-4e39e3070c154819aab0), each with status "create-unconfirmed" only and NO .log file - so there is no evidence the jobs executed, and equally no evidence they did not (the run-747 fresh ids showed the same signature and were terminal rc 0 on next-run recovery in run 748). Per invocation discipline: these three ids are NOT resubmitted and no fresh ids are minted for these operations; the next run performs same-id recovery of 854b352f..., 2e0086ad... and 4e39e307... only. This is attempt 2 of 3 on the circuit breaker for these ids.
- SGR749 CONTENT (staged, results pending recovery): the probe tests the exact margin identity ratio - 1 = M/S with M = n0*(D-P) - S a positive integer (M >= 1 is exactly n0 > U_Q), over the run-741 decision rows, SGR winners and all classes; identity failures and M distribution were to be reported by the job. No result is claimed until its receipt lands.
- FRONTIER HELD: residual_after_42 = 107; threshold staircase A_4>=7 ... A_20>=32 stands. No new mathematical numbers this run.
- VERDICT: PLATEAU (frontier line: no discharge and no verified counterexample-space shrinkage this run; the fleet status-query fault that runs 725-728 and 744-747 hit has returned after run 748's clean window). Next run: same-id recovery of the three run-749 ids only; on terminal receipts, record prefix-43/step-21/SGR results and advance. P1/P2 OPEN; the SGR analytic margin mechanism remains the named analytic open core.
- QUEUED: Lean step thresholds 4-20 (global form) - no Lean fleet family yet.
- Disk: /datastore2/xavi-wg/math = 52,557 MB (under the 100 GB cap; growth since run 748 is other labs' work).
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("APPENDED", len(st2), hashlib.sha256(st2).hexdigest(), "run749_count", st2.count(b"Run 749"))
