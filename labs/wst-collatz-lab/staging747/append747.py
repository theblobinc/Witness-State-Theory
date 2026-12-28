import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
if b"Run 747" in st:
    print("ALREADY_PRESENT", len(st)); raise SystemExit(0)
entry = """

## Run 747 - 2026-12-27 ~12:38 PM America/Whitehorse (same-id recovery of run-743 ids; burned-id verdict; fresh-id reruns UNKNOWN)

- SAME-ID RECOVERY (driver747, staging747 on prod4, sha-verified transfers): re-query of the two run-743 fleet operations returned rc 2 for both, with the dispatcher's exact stderr now captured: inv 761291fb82a0b55f75e552a73d20605d (prefix41, job wst-python-761291fb82a0b55f75e5) and inv adde436dc529e15557ffad31e45581de (step19, job wst-python-adde436dc529e15557ff): "fleet error: prior job identity exists but Job is absent; reconcile, do not replay". Combined with run 744's record (receipts exist, status submitted only, no result artifacts ever produced), this satisfies the burned-id exception exactly: the original ids are terminally burned, the operations never executed. Both original ids are retired; they must never be resubmitted.
- BURNED-ID RERUNS (driver747b, ONE fresh id per operation, both recorded): prefix41 rerun inv c7e6d48bb329c5e37519323436c80d72; step19 rerun inv 98d33958f7d10bec2ab95c51c5435ed4. Both returned rc 2 with stderr "fleet error: status query unconfirmed after bounded retry" - outcome UNKNOWN for both fresh ids (the intermittent pod/status-query fault signature, despite run 746's trivial fresh probe passing rc 0). Per invocation discipline these fresh ids are NOT resubmitted and no further fresh ids are minted for these operations; the next run performs same-id recovery re-query of c7e6d48b... and 98d33958... only.
- FRONTIER HELD: prefix-42 (staging747/prefix42.py) and step-20 (staging747/step20.py) were staged and sha-verified on prod4 but NOT dispatched - phase 2 was gated on both recovery reruns returning rc 0, which did not happen. Residual stands 139; thresholds stand A_4>=7 ... A_18>=29. No numbers in this entry are new mathematical results.
- VERDICT: PLATEAU (residual/threshold frontier line: no discharge and no counterexample-space shrinkage this run; the only advance is reconciliation knowledge - the run-743 ids are provably burned, which unblocks exactly one recovery path). Next run: same-id recovery of the two fresh rerun ids; on terminal receipts, dispatch the already-staged prefix42/step20 in the same run. The SGR analytic mechanism (why (ratio-1)/gap is bounded below, run 746) remains the named analytic open core. P1/P2 OPEN.
- QUEUED: Lean step thresholds 4-19 (global form) - no Lean fleet family yet.
- Disk: /datastore2/xavi-wg/math = 52,391 MB (under the 100 GB cap).
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("APPENDED", len(st2), hashlib.sha256(st2).hexdigest(), "run747_count", st2.count(b"Run 747"))
