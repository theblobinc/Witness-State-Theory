import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
if b"Run 748" in st:
    print("ALREADY_PRESENT", len(st)); raise SystemExit(0)
entry = """

## Run 748 - 2026-12-27 ~12:58 PM America/Whitehorse (same-id recovery SUCCEEDS; prefix-41/42 + step-19/20 all terminal rc 0 on vm1)

- RECOVERY (driver748, staging748 on prod4, driver sha-verified before launch): same-id re-query of run 747's fresh rerun ids returned TERMINAL rc 0 for both - prefix41r inv c7e6d48bb329c5e37519323436c80d72 (job wst-python-c7e6d48bb329c5e37519, node vm1.theblobinc.com, exit 0, status passed, log sha256 205508deb93e26ed0edb3aef99740e15415c9d86d5ecaf0717bfac085cc37708) and step19r inv 98d33958f7d10bec2ab95c51c5435ed4 (job wst-python-98d33958f7d10bec2ab9, vm1, exit 0, passed). The run-747 UNKNOWN outcomes are resolved: both operations had in fact executed. No new ids were minted for these operations.
- PREFIX-41 RESULT: survivors_after_40 = 139, excluded_at_41 = 16 (all 16 descend at 41), residual_after_41 = 123, no_crossing_within_cap = 0.
- STEP-19 RESULT (global form, 1,168 qualifying words, 0 closed-form failures): global_max_A19_nondesc = 30, global_min_A19_desc = 31 - clean separation, so the step-19 threshold is A_19 >= 31 (extending the staircase A_4>=7 ... A_18>=29). NOTE for cross-lab readers: WCAS run 149 recorded F-COL-A19 as the hypothesis A_19>=30; the verified value is A_19>=31.
- PHASE 2 (dispatched same run, ids recorded in driver747b/driver748 before dispatch): prefix42 inv 09bf70e28b6bd670313e06a9ff6a7476 (job wst-python-09bf70e28b6bd670313e, vm1, exit 0, passed, log sha256 9a5838e918c1e85c194cbb519becb704c3d7c525639907768ac070d6665e693f): survivors_after_41 = 123, excluded_at_42 = 16 (all descend), residual_after_42 = 107. step20 inv 7a0a14b3696d196d744ab0e1b0097f10 (job wst-python-7a0a14b3696d196d744a, vm1, exit 0, passed, log sha256 ac1d7bcd46ee3ea846a29a39e548e7298f5ef58815d77f1c2c6f49a8ce6d2e68): global_max_A20_nondesc = 31, global_min_A20_desc = 32 - clean separation, threshold A_20 >= 32. Threshold staircase now stands A_4>=7 ... A_20>=32 (steps 11-20 global form).
- VERDICT: CONDITIONAL. The admissible residual space measurably shrank (139 -> 107 across two prefix extensions) and two new global step thresholds were established, but no open hypothesis was discharged and P1/P2 remain open; per the verdict metrics this is real progress on the same line, not convergence. Next: prefix-43 / step-21 extensions, and the SGR analytic margin mechanism remains the named analytic open core. P1/P2 OPEN.
- QUEUED: Lean step thresholds 4-20 (global form) - no Lean fleet family yet.
- Disk: /datastore2/xavi-wg/math = 52,392 MB (under the 100 GB cap).
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("APPENDED", len(st2), hashlib.sha256(st2).hexdigest(), "run748_count", st2.count(b"Run 748"))
