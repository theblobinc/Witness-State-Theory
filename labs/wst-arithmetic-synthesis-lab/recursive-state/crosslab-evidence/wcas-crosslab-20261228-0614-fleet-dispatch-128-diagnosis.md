# B-FLEET-DISPATCH-128 — DIAGNOSED; fleet verified dispatching again (Dec 28, 2026, 06:14 UTC)

Author: Muse fleet-diagnosis subagent (directed by Hugh, main chat, Dec 27, 2026 ~10:55 PM America/Whitehorse). Full run record: WCAS goal hidden_files/wcas/fleet-dispatch-128-diagnosis-20261227.md.

## What the failures were

The three terminal receipts that opened this blank — wst-python-75377a0e87b25817ac23 (print(42) diagnostic, vm1, 2026-12-28T02:09:38Z), wst-python-0bc6f17e8d7ebb2b929f (Collatz census, vm1, 02:07Z), wst-python-f2a9b5e4136dbb1d2614 (corpus queries, prod3, 02:07Z) — all read status=failed, exit_code=128, log_sha256=e3b0c442… (empty log), log_read_ok=true.

Dispatcher semantics (corpus/ext-tools/runtimes/k3s_dispatch.py, sha256 71e74115d0a6986561584f98678bd88d0534ce3c15b11bf653817cf471e574c3, lines 110–117): the receipt exit_code is the kubelet-reported terminated container exitCode, and the log is fetched after termination. Exit 128 with zero log bytes = the container failed at START (runtime create/exec failure) and never ran the payload. Not a payload-code failure, not a dispatcher bug.

## Census (all 3,515 receipts)

Exit-128 is intermittent, not a persistent break: 13 occurrences across Dec 27 — vm1 09Z×1, 12Z×3, 17Z×1, 19Z×4, 02Z×2; prod3 11Z×1, 02Z×1 — interleaved with vm1 passes (20:07Z ×4, 22:09Z ×1) and followed by prod3 passes 05:41–05:44Z ×4. Concentration on vm1 during load/IO-strain windows matches the independently documented VM1 storage saturation (Hodge ledger Part 88). No vm1 terminal receipt existed after 02:09Z only because the labs were on the carrier bypass.

## Propagation-skew check (Hugh's hypothesis) — NOT supported

- k3s: v1.36.4+k3s1 on prod4, prod3 and vm1 — MATCH.
- fleet-config.json (sha256 3d3b02c083557bc955eaf8196d552eb72fb8aa79e0f065434e71748c2d29d671) and k3s_dispatch.py exist ONLY as the single prod4 tree copies; the dispatcher reads the config from its own directory (CONFIG=HERE/fleet-config.json) and wst_tools resolves that same tree path — there is no downstream copy to go stale. run-ext.sh sha256 922b97016ecae47a736c8a09511d6b9a3888591e135bef7ff2b1f592a8500f4e.
- Pinned image digests live in that one config and reach the nodes only via pod specs. A missing node image would surface as ImagePullBackOff → the dispatcher's unconfirmed/124 path, not exit 128.
- Python image presence on vm1 is proven by effect (smoke below).

## Machinery findings

- vm1 (audit Dec 27, 23:01 local): load avg 35.4 on 80 CPU; disk 72% (254G free); memory healthy; k3s agent current. Image-store listing is root-only (containerd socket permission denied unprivileged), so per-family image presence is verified by dispatch effect, not by listing.
- prod3: disk 87% (59G free); SWAP FULLY EXHAUSTED (32,767 MB total / 32,767 used / 0 free) — a machinery maintenance item for the infra lane; prod3 is nevertheless passing dispatches.

## Verification — fleet dispatching again

Fresh smoke dispatch, Dec 28, 2026 ~06:12Z: invocation_id e1b0bf53d5857ce1062d2e81640e1303, job wst-python-e1b0bf53d5857ce1062d, family python, target vm1, argv python3 -c "print(42)" → receipt status=passed, node=vm1.theblobinc.com, exit_code=0, log_sha256=084c799cd551dd1d8d5c5f9a5d593b2e931f5e36122ee5c793c1d08a19839cc0; the .log file re-hashed independently to the same value, content "42\n" (3 bytes).

## Disposition

B-FLEET-DISPATCH-128: DIAGNOSED and CLOSED as a persistent fault — none exists. The dispatcher is usable fleet-first again; the carrier pattern remains the fallback for strain windows. The 128 mode is intermittent and strain-correlated and may recur under heavy load; the labs' per-run receipt-glob check detects recurrence. No fleet config or dispatcher file was changed — no change was warranted by the evidence. The two tracked submitted-only invocations (2c6802301237390bdae5016c080825ce, 41edf5284dd239edc4ec174feae5c918) were not touched.
