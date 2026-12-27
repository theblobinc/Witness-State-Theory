# wst_* tool package (Tier 2) — ACTIVATED Dec 25, 2026

MIT, (c) Us / TBI Contracting Inc., 2026-12-25.

ACTIVATED on Hugh's explicit go in the main chat (Dec 25, 2026,
10:49 AM) via the hand-built local connector `custom.wst-tools`
(stdio client, allowlist = the six tools, no credential, no DCR).
All six tools verified end-to-end through the connector Dec 25, 2026.
Canonical copy: /datastore2/xavi-wg/math/Witness-State-Theory/campaign/
expansion/wst_tools/ on prod4 (Hugh's project-tree rule, Dec 25, 2026);
this VM copy is the connector's working copy.

Six tools (core in `wst_tools.py`, terse schemas in `tools.json`,
activation-ready stdio JSON-RPC server in `server_stdio.py`):
wst_delta_state, wst_verify_and_summarize, wst_ast_slice,
wst_kill_and_cache_lookup, wst_lean_emit_and_check, wst_fleet_dispatch
(wraps the cluster run-ext.sh; structured RUNNER_UNAVAILABLE off-cluster).

Standards: results capped at 6,000 chars; full logs written to file with
only path + tail returned.

**Activation (programme Adaptation 2, discharged):** Hugh gave the
explicit go in the main chat Dec 25, 2026, 10:49 AM. Activation went
through the local custom-connector route (`custom.wst-tools`) — no
DCR, no external client registration. Two staged-package defects found
by the activation smoke test were fixed in place (dispatcher `name`
collision; id-less error responses); see the connector doc.

Self-test: `python3 selftest.py` — all PASS 2026-12-25 (fifth programme
run). lean_emit_and_check reported EMITTED_NOT_CHECKED on this host (no
local Lean binary; Lean lives on the cluster nodes) — honest status,
never a faked pass.

`lean_lib/WstFarkas.lean`: first Lean macro template (Tier 2 item 2),
staged via wst_lean_emit_and_check into `lean_stage/`; node-side compile
check still owed before any lab imports it.
