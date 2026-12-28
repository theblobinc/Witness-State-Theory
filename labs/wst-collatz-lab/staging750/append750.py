import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
if b"Run 750" in st:
    print("ALREADY_PRESENT", len(st)); raise SystemExit(0)
entry = """

## Run 750 - 2026-12-27 ~1:28 PM America/Whitehorse (run-749 ids BURNED - dispatcher: Job absent; one fresh id per op dispatched, all UNKNOWN status-query; same-id recovery queued)

- SAME-ID RECOVERY ATTEMPT 3 (driver750, staging750 on prod4, driver sha-verified before launch): re-query of run 749's three ids - prefix43 inv 854b352febdfb84cc27fb77cf0cc072f, step21 inv 2e0086ad91501a9a13c8ce26b6712258, sgr749 inv 4e39e3070c154819aab07e8e3a33aaa2 - all returned rc 2 with dispatcher stderr verbatim "fleet error: prior job identity exists but Job is absent; reconcile, do not replay". Combined with run 749's create-unconfirmed receipts (no logs, no artifacts), this is the burned-id exception (run-747 precedent, same signature): the three original ids are RETIRED, never resubmitted.
- BURNED-ID RERUNS (driver750b, staging750 sha-verified; ONE fresh id per operation, both id sets recorded here): prefix43r inv f4d3166bcb89a9aea993fbc1994c1aac, step21r inv 96680b3bcdc03b6828db5ff9a837dc9e, sgr749r inv 0382d103642ae525ac440a875765e8e1 - all three returned rc 2, stderr "fleet error: status query unconfirmed after bounded retry" = UNKNOWN. This is the same signature run 747's fresh ids showed before resolving terminal rc 0 on next-run recovery (run 748). Per discipline: NO further submissions or fresh ids this run; the next run performs same-id recovery of f4d3166b..., 96680b3b... and 0382d103... only.
- FRONTIER HELD: residual_after_42 = 107; threshold staircase A_4>=7 ... A_20>=32 stands. No new mathematical numbers claimed - prefix-43, step-21 and the SGR margin results remain pending the fresh ids' receipts.
- VERDICT: PLATEAU (frontier line: no discharge and no verified counterexample-space shrinkage; progress this run is reconciliation knowledge only - the run-749 ids are now proven burned rather than merely unconfirmed, and live replacement ids are in flight). P1/P2 OPEN; the SGR analytic margin mechanism remains the named analytic open core.
- QUEUED: Lean step thresholds 4-20 (global form) - no Lean fleet family yet.
- Disk: /datastore2/xavi-wg/math = 52,558 MB (under the 100 GB cap).
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("APPENDED", len(st2), hashlib.sha256(st2).hexdigest(), "run750_count", st2.count(b"Run 750"))
