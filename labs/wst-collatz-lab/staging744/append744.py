import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
if b"Run 744" in st:
    print("ALREADY_PRESENT", len(st)); raise SystemExit(0)
entry = """

## Run 744 - 2026-12-27 ~11:53 AM America/Whitehorse (per-class residue test; run-743 fleet recovery attempt 2)

- RECOVERY, run 743 fleet jobs: receipts for inv 761291fb82a0b55f75e552a73d20605d (prefix41, job wst-python-761291fb82a0b55f75e5) and adde436dc529e15557ffad31e45581de (step19, job wst-python-adde436dc529e15557ff) exist with status "submitted" only (3,478 receipts globbed). Same-id recovery re-query this run (driver744, original ids only, no fresh ids, no resubmission): BOTH returned CLI rc 2 again ("fleet error: pod query failed" class). That is unconfirmable attempt 2 of 3 on the circuit breaker for these two operations; one more unconfirmable attempt and they are marked BLOCKED-RECONCILIATION. Prefix residual stands at 139 and thresholds stand at A_18>=29 until these jobs reconcile. New fleet launches QUEUED while the pod-query fault persists (fleet-wide: WCAS also reports a submitted-only fleet id).
- PER-CLASS RESIDUE / WORD-STRUCTURE TEST (run 743's named next attack; staging744/residue744.py, rc 0, run in driver744 on prod4 as a light read of existing extract data): for all 31 decision rows (k*=10..40) and both buckets, the best-ratio class was recomputed exactly from its best_n0 trajectory - 62 classes, closed-form identity asserted per class, ratio round-trip vs extract741b: 0 mismatches. 19 per-class features tested for winner/loser separation (a_first, a_last, a_max, n_ge2, n_eq1, A mod 3, A mod 4, n0 mod 3/5/7/8/16, S mod 3, S mod 5, first/last position of a_i>=2, A in first/second half of the word, n_k* mod 3): 0 of 19 separable - every feature's winner range overlaps its loser range. Two features are degenerate: a_first = 1 in all 62 classes, and last_ge2_pos is identical in both buckets on all 31 rows (the crossing step itself always carries a_i>=2). RESULT: no single per-class residue or word statistic separates the argmin bucket either. Combined with runs 741-743, the single-statistic separator hunt is now exhausted at bucket level AND class level; the winner is not determined by any tested local statistic of the extremal class.
- VERDICT: CONDITIONAL (second consecutive CONDITIONAL on the separator line: runs 743+744). Per the self-improvement rule, the next run REDIRECTS off separator statistics to the open core: the two-regime dual-bound attack on P2 (Large-Gap: U_Q small; Small-Gap/convergent: R_g forced to modulus scale), starting from the argmin classes' (D-P)/P vs R_g/D split over the 31 decision rows plus the full-population hdual data - an analytic split, not another statistic scan. P1/P2 remain OPEN; nothing here is a proof.
- QUEUED: Lean step thresholds 4-18 (global form through A_18>=29) and step-19 - no Lean fleet family yet; prefix-41/step-19 fleet jobs UNKNOWN (above); prefix-42/step-20 launches held while the fleet pod-query fault persists.
- Disk: /datastore2/xavi-wg/math = 52,390 MB (under the 100 GB cap). STATE head unchanged in substance: P1/P2 OPEN, residual 139, thresholds A_4>=7 ... A_18>=29.
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("APPENDED", len(st2), hashlib.sha256(st2).hexdigest(), "run744_count", st2.count(b"Run 744"))
